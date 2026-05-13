/// AI companion for Flutter apps. Drop-in chat, type-safe actions,
/// multi-provider support, and zero-config backend deploy.
library;

export 'src/action.dart'
    show
        CompanionAction,
        GoBackAction,
        NavigateAction,
        SetTextAction,
        TapAction;
export 'src/config.dart' show AiCompanionConfig;
export 'src/controller.dart' show AiCompanionController;
export 'src/exceptions.dart'
    show
        CompanionException,
        ProtocolVersionMismatchException,
        ServerErrorException,
        TransportException;
export 'src/semantic_element.dart' show SemanticBounds, SemanticElement;
export 'src/transport.dart' show CompanionTransport, HttpTransport;
export 'src/widget.dart' show AiCompanion, AiCompanionScope;
export 'src/wire.dart'
    show
        CompanionContext,
        CompanionMessage,
        CompanionMessageRole,
        CompanionRequest,
        CompanionResponse,
        kCompanionProtocolVersion;
