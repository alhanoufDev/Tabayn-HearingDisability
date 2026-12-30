//  Created by Miznah Almodaibri

import SwiftUI
import Speech
import AVFoundation

struct SpeechToTextView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var speech = SpeechRecognizer()

    var body: some View {
        VStack(spacing: 24) {
            HStack {
                Button { dismiss() } label: {
                    Image(systemName: "xmark").frame(width: 32, height: 32)
                }
                .buttonStyle(.glass)
                .buttonBorderShape(.circle)
                .accessibilityLabel("إغلاق")
                Spacer()
            }

            ScrollView {
                Text(speech.text.isEmpty ? "اضغط المايك وتكلم" : speech.text)
                    .font(.custom("GeezaPro-Bold", size: 52))
                    .foregroundStyle(Color(hex: 0x0B4F57))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            }
            .defaultScrollAnchor(.bottom, for: .sizeChanges)

            if let error = speech.error {
                Text(error).foregroundStyle(.red)
            }

            Text(speech.isListening ? "أسمعك الآن..." : " ")

            Button {
                if speech.isListening {
                    speech.stop()
                } else {
                    Task { await speech.start() }
                }
            } label: {
                Image(systemName: speech.isListening ? "stop.fill" : "mic.fill")
                    .font(.system(size: 36))
                    .frame(width: 72, height: 72)
            }
            .buttonStyle(.glassProminent)
            .buttonBorderShape(.circle)
            .tint(speech.isListening ? .red : Color(hex: 0x0B626B))
            .accessibilityLabel(speech.isListening ? "إيقاف" : "تكلم")
        }
        .padding(24)
        .environment(\.layoutDirection, .rightToLeft)
        .onDisappear { speech.stop() }
    }
}

@MainActor @Observable
final class SpeechRecognizer {
    var text = ""
    var isListening = false
    var error: String?

    private let recognizer = SFSpeechRecognizer(locale: Locale(identifier: "ar-SA"))
    private let engine = AVAudioEngine()
    private var request: SFSpeechAudioBufferRecognitionRequest?
    private var task: SFSpeechRecognitionTask?
    private var session = 0

    func start() async {
        error = nil
        guard await Self.askSpeech(), await AVAudioApplication.requestRecordPermission() else {
            error = "اسمح بالمايك والتعرف على الكلام من الإعدادات"
            return
        }
        guard let recognizer, recognizer.isAvailable else {
            error = "التعرف على الكلام غير متاح الآن"
            return
        }
        do {
            stop()
            text = ""
            let audio = AVAudioSession.sharedInstance()
            try audio.setCategory(.record, mode: .measurement, options: .duckOthers)
            try audio.setActive(true)

            let request = SFSpeechAudioBufferRecognitionRequest()
            request.shouldReportPartialResults = true
            self.request = request

            guard engine.inputNode.outputFormat(forBus: 0).sampleRate > 0 else {
                error = "ما فيه مايك متاح"
                return
            }
            Self.installTap(on: engine.inputNode, request: request)
            engine.prepare()
            try engine.start()
            isListening = true

            session += 1
            let current = session
            task = Self.makeTask(recognizer, request) { [weak self] result, finished in
                Task { @MainActor in
                    guard let self, current == self.session else { return }
                    if let result { self.text = result }
                    if finished { self.stop() }
                }
            }
        } catch {
            stop()
            self.error = "ما قدرت أشغل المايك"
        }
    }

    func stop() {
        engine.stop()
        engine.inputNode.removeTap(onBus: 0)
        request?.endAudio()
        task?.finish()
        request = nil
        task = nil
        isListening = false
    }

    // هذي الدوال تشتغل برا الواجهة عشان التطبيق ما يطيح
    private nonisolated static func askSpeech() async -> Bool {
        await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { status in
                continuation.resume(returning: status == .authorized)
            }
        }
    }

    private nonisolated static func installTap(on node: AVAudioInputNode,
                                               request: SFSpeechAudioBufferRecognitionRequest) {
        node.removeTap(onBus: 0)
        node.installTap(onBus: 0, bufferSize: 1024, format: node.outputFormat(forBus: 0)) { buffer, _ in
            request.append(buffer)
        }
    }

    private nonisolated static func makeTask(_ recognizer: SFSpeechRecognizer,
                                             _ request: SFSpeechAudioBufferRecognitionRequest,
                                             onUpdate: @escaping @Sendable (String?, Bool) -> Void) -> SFSpeechRecognitionTask {
        recognizer.recognitionTask(with: request) { result, error in
            onUpdate(result?.bestTranscription.formattedString,
                     error != nil || result?.isFinal == true)
        }
    }
}
