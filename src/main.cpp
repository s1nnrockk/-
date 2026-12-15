#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickStyle>

int main(int argc, char *argv[])
{
    QQuickStyle::setStyle("Material");

    QGuiApplication app(argc, argv);
    app.setApplicationName("ТВ Бабушка");
    app.setOrganizationName("s1nnrockk");

    QQmlApplicationEngine engine;
    engine.loadFromModule("TVBabushka", "Main");

    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
