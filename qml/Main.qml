import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts

ApplicationWindow {
    id: window
    visible: true
    width: 412
    height: 900
    minimumWidth: 360
    title: "ТВ Бабушка"
    color: "#14141C"

    Material.theme: Material.Dark
    Material.accent: "#B69CFF"
    Material.primary: "#B69CFF"

    property int currentLesson: -1
    property string searchQuery: ""
    property int currentStep: 0

    readonly property var currentLessonData: currentLesson >= 0 && currentLesson < lessons.count
                                              ? lessons.get(currentLesson)
                                              : null

    readonly property var activeSteps: currentLessonData
                                     ? currentLessonData.steps.split("\n\n")
                                     : []

    readonly property string stepText: activeSteps.length > 0
                                     ? activeSteps[Math.min(currentStep, activeSteps.length - 1)]
                                     : ""

    readonly property bool isImportantStep: stepText.indexOf("Важно:") === 0

    ListModel {
        id: lessons
        ListElement {
            title: "Включить телевизор"
            subtitle: "Найдём кнопку питания"
            symbol: "⏻"
            color: "#362E46"
            ink: "#E5D8FF"
            steps: "Возьмите пульт в руку.\n\nНайдите кнопку с символом ⏻. Обычно она находится в верхней части пульта.\n\nНажмите её один раз и подождите несколько секунд."
        }
        ListElement {
            title: "Изменить громкость"
            subtitle: "Сделаем звук громче или тише"
            symbol: "♫"
            color: "#27374F"
            ink: "#D3E4FF"
            steps: "Найдите на пульте кнопки VOL + и VOL −.\n\nНажимайте VOL +, чтобы сделать звук громче.\n\nНажимайте VOL −, чтобы сделать звук тише."
        }
        ListElement {
            title: "Переключить канал"
            subtitle: "Перейдём на другую передачу"
            symbol: "▣"
            color: "#442A38"
            ink: "#FFD3DF"
            steps: "Найдите кнопки PROG + и PROG −.\n\nНажмите PROG +, чтобы перейти на следующий канал.\n\nНажмите PROG −, чтобы вернуться назад."
        }
        ListElement {
            title: "Научиться управлять меню"
            subtitle: "Стрелки, кнопка OK и возврат назад"
            symbol: "✥"
            color: "#243C39"
            ink: "#CCF3EA"
            steps: "Шаг 1. Нажмите HOME (домик), чтобы открыть главное меню телевизора.\n\nШаг 2. Нажимайте стрелки вверх, вниз, вправо и влево, чтобы передвигаться по пунктам на экране.\n\nШаг 3. Когда нужный пункт выделен, нажмите OK в центре стрелок.\n\nШаг 4. Если открыли не то, нажмите BACK (назад) один раз.\n\nПодсказка: нажимайте кнопки спокойно, по одному разу, и ждите реакции телевизора."
        }
        ListElement {
            title: "Открыть YouTube"
            subtitle: "Посмотрим видео"
            symbol: "▶"
            color: "#483524"
            ink: "#FFE2C4"
            steps: "Шаг 1. Нажмите кнопку HOME (домик) на пульте.\n\nШаг 2. На экране телевизора откроется главное меню. Найдите раздел Приложения (Apps).\n\nШаг 3. Стрелками на пульте выберите YouTube. Нажмите OK.\n\nШаг 4. Подождите, пока YouTube загрузится. Чтобы выбрать видео, используйте стрелки и кнопку OK.\n\nВажно: не нажимайте отдельную кнопку YouTube на пульте — если она не работает, открывайте приложение через HOME. Названия пунктов меню могут немного отличаться."
        }
        ListElement {
            title: "Открыть Netflix"
            subtitle: "Найдём приложение через меню телевизора"
            symbol: "N"
            color: "#442A38"
            ink: "#FFD3DF"
            steps: "Шаг 1. Нажмите кнопку HOME (домик) на пульте.\n\nШаг 2. Найдите раздел Приложения (Apps).\n\nШаг 3. Стрелками выберите Netflix и нажмите OK.\n\nШаг 4. Дождитесь загрузки. Если телевизор попросит войти в аккаунт, остановитесь и попросите близкого помочь.\n\nЕсли Netflix не отображается в списке, возможно, приложение недоступно для этой модели телевизора или его нужно установить."
        }
        ListElement {
            title: "Пульт не реагирует"
            subtitle: "Проверим самые простые причины"
            symbol: "?"
            color: "#243C39"
            ink: "#CCF3EA"
            steps: "Шаг 1. Подойдите так, чтобы между пультом и телевизором ничего не закрывало путь.\n\nШаг 2. Направьте верхнюю часть пульта на телевизор и нажмите нужную кнопку один раз.\n\nШаг 3. Если реакции нет, попросите близкого проверить батарейки и правильно ли они установлены.\n\nШаг 4. Если пульт всё равно не работает, не разбирайте его самостоятельно — попросите близкого помочь."
        }
        ListElement {
            title: "Выключить звук"
            subtitle: "Временно выключим и включим звук"
            symbol: "♫"
            color: "#483524"
            ink: "#FFE2C4"
            steps: "Шаг 1. Найдите на пульте кнопку MUTING или кнопку со значком перечёркнутого динамика.\n\nШаг 2. Нажмите её один раз. Звук должен исчезнуть.\n\nШаг 3. Чтобы вернуть звук, нажмите эту же кнопку ещё раз.\n\nЕсли такой кнопки нет, используйте VOL −, чтобы сделать звук тише, и VOL +, чтобы снова сделать громче."
        }
        ListElement {
            title: "Выбрать HDMI"
            subtitle: "Переключим телевизор на приставку или другое устройство"
            symbol: "▣"
            color: "#27374F"
            ink: "#D3E4FF"
            steps: "Шаг 1. Найдите кнопку INPUT или SOURCE на пульте. Иногда на ней нарисован прямоугольник со стрелкой.\n\nШаг 2. Нажмите её один раз. На экране появится список источников сигнала.\n\nШаг 3. Стрелками выберите нужный вход, например HDMI 1 или HDMI 2.\n\nШаг 4. Нажмите OK и подождите несколько секунд.\n\nЕсли кнопки INPUT или SOURCE нет, не нажимайте случайные кнопки — попросите близкого показать, где в меню находится выбор входа."
        }
        ListElement {
            title: "Вернуться к телевизору"
            subtitle: "Закроем приложение и найдём каналы"
            symbol: "⌂"
            color: "#273E34"
            ink: "#D2F2DC"
            steps: "Шаг 1. Нажмите BACK (назад) несколько раз, пока не выйдете из открытого видео или приложения.\n\nШаг 2. Если появилось главное меню, найдите раздел ТВ или Live TV стрелками.\n\nШаг 3. Выберите ТВ и нажмите OK.\n\nЕсли такого пункта нет, нажмите кнопку TV на пульте, если она есть. Названия меню могут отличаться в зависимости от модели телевизора."
        }
        ListElement {
            title: "Открыть ivi"
            subtitle: "Найдём фильмы и сериалы"
            symbol: "ivi"
            color: "#442A38"
            ink: "#FFD3DF"
            steps: "Шаг 1. Нажмите HOME (домик) на пульте. Не используйте отдельную кнопку ivi, если она не работает.\n\nШаг 2. Найдите на экране раздел Приложения (Apps).\n\nШаг 3. Стрелками выберите приложение ivi и нажмите OK. Подождите, пока оно откроется.\n\nШаг 4. Выберите фильм или мультфильм стрелками и нажмите OK.\n\nЕсли ivi нет в списке, возможно, приложение не установлено или недоступно на этой модели телевизора. Попросите близкого помочь с установкой."
        }
        ListElement {
            title: "Пауза и продолжение видео"
            subtitle: "Остановим фильм и включим снова"
            symbol: "Ⅱ"
            color: "#27374F"
            ink: "#D3E4FF"
            steps: "Шаг 1. Когда фильм идёт, нажмите OK или центральную кнопку пульта один раз. На экране могут появиться кнопки управления.\n\nШаг 2. Выберите значок паузы (Ⅱ) стрелками и нажмите OK. На некоторых приложениях пауза срабатывает сразу от кнопки OK.\n\nШаг 3. Чтобы продолжить просмотр, выберите значок ▶ и нажмите OK.\n\nПодсказка: если не получилось, нажмите BACK один раз и попробуйте снова."
        }
        ListElement {
            title: "Найти фильм или мультфильм"
            subtitle: "Выберем то, что хочется посмотреть"
            symbol: "⌕"
            color: "#243C39"
            ink: "#CCF3EA"
            steps: "Шаг 1. Откройте нужное приложение, например YouTube или ivi.\n\nШаг 2. Найдите значок лупы или слово Поиск. Перемещайтесь стрелками и нажмите OK.\n\nШаг 3. Если на экране появилась клавиатура, выбирайте буквы стрелками и нажимайте OK.\n\nШаг 4. Выберите подходящий результат и нажмите OK.\n\nЕсли вводить название неудобно, можно выбрать фильм из разделов на главной странице приложения."
        }
        ListElement {
            title: "Если видео не загружается"
            subtitle: "Проверим подключение к интернету"
            symbol: "⌁"
            color: "#483524"
            ink: "#FFE2C4"
            steps: "Шаг 1. Подождите немного: иногда видео загружается не сразу.\n\nШаг 2. Нажмите BACK один раз и попробуйте открыть видео ещё раз.\n\nШаг 3. Если появляется сообщение об отсутствии сети, телевизор может быть отключён от Wi-Fi.\n\nШаг 4. Попросите близкого проверить подключение телевизора к домашнему Wi-Fi. Не меняйте настройки сети самостоятельно, если не уверены."
        }
        ListElement {
            title: "Правильно выйти из приложения"
            subtitle: "Вернёмся на главный экран телевизора"
            symbol: "⌂"
            color: "#273E34"
            ink: "#D2F2DC"
            steps: "Шаг 1. Нажмите BACK (назад) один или несколько раз, чтобы закрыть меню или выйти из просмотра.\n\nШаг 2. Если хотите вернуться на главный экран, нажмите HOME (домик).\n\nШаг 3. На главном экране можно выбрать другое приложение или раздел ТВ.\n\nНе отключайте телевизор из розетки для выхода из приложения."
        }
        ListElement {
            title: "Настроить таймер сна"
            subtitle: "Чтобы телевизор выключился сам"
            symbol: "◷"
            color: "#362E46"
            ink: "#E5D8FF"
            steps: "Шаг 1. Нажмите HOME и найдите Настройки (Settings).\n\nШаг 2. Найдите раздел Таймеры (Timers) или Таймер сна (Sleep Timer). Название зависит от модели.\n\nШаг 3. Выберите время, через которое телевизор должен выключиться, и нажмите OK.\n\nШаг 4. Чтобы отменить таймер, вернитесь в этот раздел и выберите Выкл. Если не нашли нужный пункт, попросите близкого помочь."
        }
        ListElement {
            title: "Включить субтитры"
            subtitle: "Если хочется читать слова из фильма"
            symbol: "CC"
            color: "#27374F"
            ink: "#D3E4FF"
            steps: "Шаг 1. Во время просмотра нажмите OK, чтобы показать панель управления видео.\n\nШаг 2. Найдите значок CC, Субтитры или значок диалога. Иногда этот пункт находится в настройках самого приложения.\n\nШаг 3. Выберите нужный язык стрелками и нажмите OK.\n\nШаг 4. Чтобы убрать субтитры, откройте этот пункт снова и выберите Выкл. Не во всех фильмах доступны субтитры."
        }
        ListElement {
            title: "Изменить режим изображения"
            subtitle: "Выберем комфортную картинку"
            symbol: "☼"
            color: "#483524"
            ink: "#FFE2C4"
            steps: "Шаг 1. Нажмите HOME и откройте Настройки (Settings).\n\nШаг 2. Найдите Изображение (Picture) или Экран.\n\nШаг 3. Если доступны режимы Стандартный, Кино или Яркий, выберите тот, который нравится.\n\nШаг 4. Если не уверены, оставьте прежние настройки. Названия пунктов отличаются у разных моделей Sony."
        }
        ListElement {
            title: "Проверить подключение к Wi-Fi"
            subtitle: "Если приложения не открываются"
            symbol: "⌁"
            color: "#243C39"
            ink: "#CCF3EA"
            steps: "Шаг 1. Если YouTube или ivi не загружается, телевизор мог потерять подключение к интернету.\n\nШаг 2. Нажмите HOME и откройте Настройки (Settings).\n\nШаг 3. Найдите Сеть (Network) или Интернет и посмотрите, подключён ли телевизор к Wi-Fi.\n\nШаг 4. Если сеть отключена или телевизор просит пароль, попросите близкого помочь. Не меняйте пароль самостоятельно."
        }
        ListElement {
            title: "Перемотать фильм"
            subtitle: "Пауза, продолжение и поиск нужного места"
            symbol: "▶"
            color: "#442A38"
            ink: "#FFD3DF"
            steps: "Шаг 1. Во время просмотра нажмите OK, чтобы открыть панель управления.\n\nШаг 2. Выберите Пауза (Ⅱ), чтобы остановить видео, или Воспроизведение (▶), чтобы продолжить.\n\nШаг 3. Для перемотки используйте значки перемотки или полосу времени, если они есть на экране.\n\nШаг 4. В разных приложениях управление может отличаться. Если запутались, нажмите BACK один раз."
        }
        ListElement {
            title: "Нет звука"
            subtitle: "Проверим громкость и отключение звука"
            symbol: "♫"
            color: "#483524"
            ink: "#FFE2C4"
            steps: "Шаг 1. Нажмите VOL + несколько раз, чтобы проверить громкость.\n\nШаг 2. Проверьте, не включено ли отключение звука кнопкой MUTING. Нажмите её один раз, если звук выключен.\n\nШаг 3. Если подключена приставка или колонки, убедитесь, что они включены.\n\nШаг 4. Если звука всё равно нет, не меняйте сложные настройки — попросите близкого помочь."
        }
        ListElement {
            title: "Нет изображения"
            subtitle: "Если экран чёрный или написано Нет сигнала"
            symbol: "▣"
            color: "#27374F"
            ink: "#D3E4FF"
            steps: "Шаг 1. Убедитесь, что телевизор включён. Нажмите POWER один раз и подождите.\n\nШаг 2. Если написано Нет сигнала, возможно, выбран неправильный вход. Нажмите INPUT или SOURCE.\n\nШаг 3. Если пользуетесь приставкой, попросите близкого проверить, включена ли она и подключён ли кабель.\n\nШаг 4. Не вытаскивайте кабели из розетки самостоятельно. Если экран остаётся чёрным, обратитесь за помощью."
        }
        ListElement {
            title: "Переключиться между приложениями"
            subtitle: "Например, с ivi на YouTube"
            symbol: "▦"
            color: "#243C39"
            ink: "#CCF3EA"
            steps: "Шаг 1. Нажмите HOME (домик), чтобы открыть главное меню телевизора.\n\nШаг 2. Найдите раздел Приложения (Apps).\n\nШаг 3. Стрелками выберите другое приложение, например ivi или YouTube, и нажмите OK.\n\nШаг 4. Подождите, пока новое приложение откроется. Если старое видео продолжает звучать, сначала нажмите BACK, чтобы выйти из него."
        }
        ListElement {
            title: "Вернуться к обычным телеканалам"
            subtitle: "Выйдем из приложений и вернёмся к ТВ"
            symbol: "⌂"
            color: "#273E34"
            ink: "#D2F2DC"
            steps: "Шаг 1. Нажмите HOME (домик).\n\nШаг 2. Найдите раздел ТВ, Live TV или Каналы. Название зависит от модели телевизора.\n\nШаг 3. Выберите этот раздел стрелками и нажмите OK.\n\nЕсли такого пункта нет, нажмите кнопку TV на пульте, если она есть. Если не получается, попросите близкого показать нужный пункт."
        }
        ListElement {
            title: "Что означают кнопки пульта"
            subtitle: "Разберём основные обозначения"
            symbol: "⌘"
            color: "#362E46"
            ink: "#E5D8FF"
            steps: "Важно: у разных пультов Sony кнопки могут выглядеть и располагаться по-разному. Ищите надпись или похожий значок — не обязательно точное место.\n\nPOWER или ⏻ — включает и выключает телевизор.\n\nHOME или значок домика — открывает главное меню телевизора.\n\nСтрелки и OK — помогают выбрать пункт на экране и открыть его.\n\nBACK или RETURN — возвращает на предыдущий экран.\n\nVOL + и VOL − — делают звук громче или тише.\n\nCH или PROG + и − — переключают телеканалы.\n\nINPUT или SOURCE — выбирает подключённое устройство, например HDMI.\n\nMUTING или перечёркнутый динамик — временно выключает звук.\n\nЕсли какой-то кнопки на вашем пульте нет, просто пропустите её. Не нажимайте незнакомые кнопки наугад."
        }
    }

    function lessonMatches(title, subtitle) {
        var q = searchQuery.trim()
        if (q.length === 0)
            return true
        q = q.toLocaleLowerCase()
        return title.toLocaleLowerCase().indexOf(q) !== -1
                || subtitle.toLocaleLowerCase().indexOf(q) !== -1
    }

    function filteredLessonsCount() {
        var n = 0
        for (var i = 0; i < lessons.count; ++i) {
            var item = lessons.get(i)
            if (lessonMatches(item.title, item.subtitle))
                n++
        }
        return n
    }

    function formatLessonsWord(n) {
        var mod100 = n % 100
        var mod10 = n % 10
        if (mod100 >= 11 && mod100 <= 14)
            return n + " уроков"
        if (mod10 === 1)
            return n + " урок"
        if (mod10 >= 2 && mod10 <= 4)
            return n + " урока"
        return n + " уроков"
    }

    function animateStepCard() {
        stepCard.opacity = 0.25
        stepCard.scale = 0.98
        stepAnimation.restart()
    }

    function openLesson(index) {
        currentLesson = index
        currentStep = 0
        scrollView.ScrollBar.vertical.position = 0
        animateStepCard()
    }

    function backToLessons() {
        currentLesson = -1
        currentStep = 0
        scrollView.ScrollBar.vertical.position = 0
    }

    function moveStep(direction) {
        var next = currentStep + direction
        if (next >= 0 && next < activeSteps.length) {
            currentStep = next
            animateStepCard()
        }
    }

    header: ToolBar {
        height: 66
        background: Rectangle {
            color: "#14141C"
            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                height: 1
                color: "#242432"
            }
        }
        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 20
            anchors.rightMargin: 20

            Label {
                text: "ТВ помощник"
                font.pixelSize: 21
                font.weight: Font.Bold
                color: "#F6F2FC"
                Layout.fillWidth: true
            }

            Rectangle {
                radius: 10
                color: "#252136"
                border.color: "#3C3359"
                border.width: 1
                Layout.preferredWidth: badgeLabel.implicitWidth + 18
                Layout.preferredHeight: 28

                Label {
                    id: badgeLabel
                    anchors.centerIn: parent
                    text: "SONY"
                    font.pixelSize: 12
                    font.weight: Font.Bold
                    font.letterSpacing: 1.0
                    color: "#C4AFFF"
                }
            }
        }
    }

    ScrollView {
        id: scrollView
        anchors.fill: parent
        clip: true
        contentWidth: availableWidth

        ColumnLayout {
            width: parent.width
            spacing: 18

            Item { Layout.preferredHeight: 2 }

            // Приветственный баннер на главном экране
            Rectangle {
                visible: currentLesson < 0
                Layout.fillWidth: true
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                Layout.preferredHeight: visible ? 186 : 0
                radius: 28
                clip: true
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#2F2640" }
                    GradientStop { position: 0.55; color: "#242234" }
                    GradientStop { position: 1.0; color: "#1E2A3B" }
                }

                Rectangle {
                    width: 170
                    height: 170
                    radius: 85
                    x: parent.width - 105
                    y: -52
                    color: "#B69CFF"
                    opacity: 0.14

                    SequentialAnimation on scale {
                        loops: Animation.Infinite
                        NumberAnimation { to: 1.1; duration: 2800; easing.type: Easing.InOutSine }
                        NumberAnimation { to: 1.0; duration: 2800; easing.type: Easing.InOutSine }
                    }
                }

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 22
                    spacing: 8

                    Label {
                        text: "Здравствуйте! ♥"
                        color: "#F8F4FF"
                        font.pixelSize: 28
                        font.weight: Font.Bold
                    }

                    Label {
                        text: "Освоим телевизор спокойно,\nпо одному простому шагу."
                        color: "#DBD3EA"
                        font.pixelSize: 17
                        lineHeight: 1.25
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                    }

                    Item { Layout.fillHeight: true }

                    Label {
                        text: "Не спешите. Всё обязательно получится."
                        color: "#C5B0FF"
                        font.pixelSize: 14
                        font.weight: Font.DemiBold
                    }
                }
            }

            // Экран выбора урока и поиска
            ColumnLayout {
                visible: currentLesson < 0
                Layout.fillWidth: true
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                spacing: 12

                Label {
                    text: "Выберите, чему хотите научиться"
                    color: "#F6F2FC"
                    font.pixelSize: 20
                    font.weight: Font.Bold
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    TextField {
                        id: lessonSearch
                        Layout.fillWidth: true
                        Layout.preferredHeight: 56
                        placeholderText: "Найти урок… например, звук"
                        placeholderTextColor: "#8E869C"
                        color: "#F6F2FC"
                        font.pixelSize: 16
                        leftPadding: 18
                        rightPadding: 16
                        onTextChanged: searchQuery = text

                        background: Rectangle {
                            radius: 18
                            color: "#20212C"
                            border.color: lessonSearch.activeFocus ? "#B69CFF" : "#363545"
                            border.width: lessonSearch.activeFocus ? 2 : 1
                            Behavior on border.color { ColorAnimation { duration: 150 } }
                        }
                    }

                    Button {
                        Layout.preferredWidth: 56
                        Layout.preferredHeight: 56
                        visible: searchQuery.length > 0
                        onClicked: {
                            lessonSearch.clear()
                            lessonSearch.focus = false
                        }
                        background: Rectangle {
                            radius: 18
                            color: "#322B42"
                            border.color: "#4C4266"
                            border.width: 1
                        }
                        contentItem: Label {
                            text: "×"
                            color: "#EFE7FF"
                            font.pixelSize: 26
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    Layout.topMargin: 2

                    Label {
                        text: searchQuery.length > 0 ? "РЕЗУЛЬТАТЫ ПОИСКА" : "ВСЕ УРОКИ"
                        color: "#C4BCCE"
                        font.pixelSize: 12
                        font.weight: Font.Bold
                        font.letterSpacing: 1.1
                        Layout.fillWidth: true
                    }

                    Label {
                        text: formatLessonsWord(filteredLessonsCount())
                        color: "#C5B0FF"
                        font.pixelSize: 13
                        font.weight: Font.DemiBold
                    }
                }

                Rectangle {
                    visible: searchQuery.length > 0 && filteredLessonsCount() === 0
                    Layout.fillWidth: true
                    Layout.preferredHeight: 74
                    radius: 20
                    color: "#20212C"
                    border.color: "#363545"
                    border.width: 1

                    Label {
                        anchors.fill: parent
                        anchors.margins: 18
                        text: "Ничего не найдено. Попробуйте другое слово, например «пульт» или «меню»."
                        color: "#D8D2E3"
                        font.pixelSize: 15
                        verticalAlignment: Text.AlignVCenter
                        wrapMode: Text.WordWrap
                    }
                }

                Repeater {
                    model: lessons
                    delegate: ItemDelegate {
                        id: lessonDelegate
                        visible: lessonMatches(model.title, model.subtitle)
                        property real introProgress: 1.0
                        opacity: introProgress
                        scale: pressed ? 0.98 : (0.96 + 0.04 * introProgress)

                        Component.onCompleted: {
                            introProgress = 0.0
                            entranceAnim.start()
                        }

                        NumberAnimation {
                            id: entranceAnim
                            target: lessonDelegate
                            property: "introProgress"
                            to: 1.0
                            duration: 280
                            easing.type: Easing.OutCubic
                        }

                        Behavior on scale {
                            NumberAnimation { duration: 130; easing.type: Easing.OutCubic }
                        }

                        Layout.fillWidth: true
                        Layout.preferredHeight: visible ? 88 : 0
                        padding: 0
                        onClicked: openLesson(index)

                        background: Rectangle {
                            radius: 20
                            color: parent.pressed ? "#2C2B3B" : "#21222E"
                            border.color: parent.pressed ? "#B69CFF" : "#363546"
                            border.width: parent.pressed ? 1.5 : 1
                            Behavior on color { ColorAnimation { duration: 120 } }
                            Behavior on border.color { ColorAnimation { duration: 120 } }
                        }

                        contentItem: RowLayout {
                            spacing: 14
                            anchors.leftMargin: 14
                            anchors.rightMargin: 14

                            Rectangle {
                                Layout.preferredWidth: 56
                                Layout.preferredHeight: 56
                                radius: 18
                                color: model.color

                                Label {
                                    anchors.centerIn: parent
                                    text: model.symbol
                                    color: model.ink
                                    font.pixelSize: model.symbol.length > 2 ? 18 : 26
                                    font.weight: Font.Bold
                                }
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 3

                                Label {
                                    text: model.title
                                    color: "#F6F2FC"
                                    font.pixelSize: 17
                                    font.weight: Font.DemiBold
                                    wrapMode: Text.WordWrap
                                    Layout.fillWidth: true
                                }

                                Label {
                                    text: model.subtitle
                                    color: "#B4ACC2"
                                    font.pixelSize: 13
                                    wrapMode: Text.WordWrap
                                    Layout.fillWidth: true
                                }
                            }

                            Label {
                                text: "›"
                                color: "#B69CFF"
                                font.pixelSize: 28
                                font.weight: Font.Medium
                            }
                        }
                    }
                }

                // Подсказка внизу списка
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 96
                    Layout.topMargin: 6
                    radius: 24
                    color: "#282238"
                    border.color: "#4B3E6E"
                    border.width: 1

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 14

                        Rectangle {
                            Layout.preferredWidth: 48
                            Layout.preferredHeight: 48
                            radius: 16
                            color: "#B69CFF"

                            Label {
                                anchors.centerIn: parent
                                text: "?"
                                color: "#191524"
                                font.pixelSize: 26
                                font.weight: Font.Bold
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 3

                            Label {
                                text: "Нужна помощь?"
                                color: "#F8F4FF"
                                font.pixelSize: 17
                                font.weight: Font.Bold
                            }

                            Label {
                                text: "Выберите любой урок и проходите его шаг за шагом."
                                color: "#CFC5E3"
                                font.pixelSize: 13
                                wrapMode: Text.WordWrap
                                Layout.fillWidth: true
                            }
                        }
                    }
                }
            }

            // Экран выбранного урока
            ColumnLayout {
                visible: currentLesson >= 0 && currentLessonData !== null
                Layout.fillWidth: true
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                spacing: 16

                Button {
                    text: "←  Назад к урокам"
                    flat: true
                    onClicked: backToLessons()
                    contentItem: Label {
                        text: parent.text
                        color: "#C5B0FF"
                        font.pixelSize: 16
                        font.weight: Font.DemiBold
                        verticalAlignment: Text.AlignVCenter
                    }
                    background: Rectangle { color: "transparent" }
                }

                Label {
                    text: currentLessonData ? currentLessonData.title : ""
                    color: "#F6F2FC"
                    font.pixelSize: 26
                    font.weight: Font.Bold
                    lineHeight: 1.15
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 108
                    radius: 24
                    color: currentLessonData ? currentLessonData.color : "#362E46"
                    border.color: "#3B394C"
                    border.width: 1

                    Label {
                        anchors.centerIn: parent
                        text: currentLessonData ? currentLessonData.symbol : ""
                        color: currentLessonData ? currentLessonData.ink : "#E5D8FF"
                        font.pixelSize: currentLessonData && currentLessonData.symbol.length > 2 ? 32 : 52
                        font.weight: Font.Bold
                    }
                }

                // Прогресс по шагам
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    RowLayout {
                        Layout.fillWidth: true

                        Label {
                            text: "ШАГ " + (currentStep + 1) + " ИЗ " + activeSteps.length
                            color: "#C5B0FF"
                            font.pixelSize: 13
                            font.weight: Font.Bold
                            font.letterSpacing: 0.8
                            Layout.fillWidth: true
                        }

                        Label {
                            text: Math.round((currentStep + 1) / Math.max(1, activeSteps.length) * 100) + "%"
                            color: "#BDB4CC"
                            font.pixelSize: 13
                            font.weight: Font.DemiBold
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 10
                        radius: 5
                        color: "#272834"
                        clip: true

                        Rectangle {
                            width: parent.width * ((currentStep + 1) / Math.max(1, activeSteps.length))
                            height: parent.height
                            radius: 5
                            color: "#B69CFF"
                            Behavior on width {
                                NumberAnimation { duration: 260; easing.type: Easing.OutCubic }
                            }
                        }
                    }
                }

                // Карточка текущего шага
                Rectangle {
                    id: stepCard
                    Layout.fillWidth: true
                    Layout.minimumHeight: 250
                    implicitHeight: Math.max(250, stepContent.implicitHeight + 48)
                    radius: 28
                    color: isImportantStep ? "#F7E7B4" : "#222330"
                    border.color: isImportantStep ? "#D9AD4B" : "#3E3D52"
                    border.width: 1.5

                    Behavior on scale {
                        NumberAnimation { duration: 220; easing.type: Easing.OutCubic }
                    }

                    Behavior on opacity {
                        NumberAnimation { duration: 180; easing.type: Easing.OutCubic }
                    }

                    ParallelAnimation {
                        id: stepAnimation
                        NumberAnimation {
                            target: stepCard
                            property: "opacity"
                            to: 1.0
                            duration: 220
                            easing.type: Easing.OutCubic
                        }
                        NumberAnimation {
                            target: stepCard
                            property: "scale"
                            to: 1.0
                            duration: 240
                            easing.type: Easing.OutCubic
                        }
                    }

                    ColumnLayout {
                        id: stepContent
                        anchors.fill: parent
                        anchors.margins: 24
                        spacing: 16

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 12

                            Rectangle {
                                Layout.preferredWidth: 52
                                Layout.preferredHeight: 52
                                radius: 18
                                color: isImportantStep ? "#E8BA55" : "#6A52AE"

                                Label {
                                    anchors.centerIn: parent
                                    text: isImportantStep ? "!" : String(currentStep + 1)
                                    color: isImportantStep ? "#2B1E07" : "#FFFFFF"
                                    font.pixelSize: 24
                                    font.weight: Font.Bold
                                }
                            }

                            Label {
                                text: isImportantStep ? "Важная подсказка" : ("Шаг " + (currentStep + 1))
                                color: isImportantStep ? "#594112" : "#C5B0FF"
                                font.pixelSize: 16
                                font.weight: Font.Bold
                            }
                        }

                        Label {
                            Layout.fillWidth: true
                            text: stepText
                            color: isImportantStep ? "#2E2109" : "#F8F5FF"
                            font.pixelSize: 20
                            lineHeight: 1.35
                            wrapMode: Text.WordWrap
                        }

                        Label {
                            Layout.fillWidth: true
                            text: currentStep === activeSteps.length - 1
                                  ? "Это последний шаг. Вы почти у цели!"
                                  : "Не торопитесь. Когда выполните этот шаг, нажмите «Далее»."
                            color: isImportantStep ? "#6E5320" : "#B9B1C7"
                            font.pixelSize: 14
                            wrapMode: Text.WordWrap
                        }
                    }
                }

                // Кнопки управления шагами
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    Button {
                        Layout.preferredWidth: 118
                        Layout.preferredHeight: 60
                        enabled: currentStep > 0
                        onClicked: moveStep(-1)

                        background: Rectangle {
                            radius: 20
                            color: parent.enabled ? "#2B2938" : "#1B1C26"
                            border.color: parent.enabled ? "#48445E" : "#292A38"
                            border.width: 1
                        }

                        contentItem: Label {
                            text: "← Назад"
                            color: parent.enabled ? "#EFEAF8" : "#696475"
                            font.pixelSize: 16
                            font.weight: Font.DemiBold
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }

                    Button {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 60
                        onClicked: {
                            if (currentStep < activeSteps.length - 1)
                                moveStep(1)
                            else
                                doneDialog.open()
                        }

                        background: Rectangle {
                            radius: 20
                            color: "#B69CFF"
                        }

                        contentItem: Label {
                            text: currentStep === activeSteps.length - 1 ? "Завершить ♥" : "Далее  →"
                            color: "#181324"
                            font.pixelSize: 18
                            font.weight: Font.Bold
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }

                Button {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 54
                    onClicked: {
                        currentStep = 0
                        animateStepCard()
                    }

                    background: Rectangle {
                        radius: 18
                        color: "#20212D"
                        border.color: "#353445"
                        border.width: 1
                    }

                    contentItem: Label {
                        text: "Начать урок заново"
                        color: "#D5CCE6"
                        font.pixelSize: 16
                        font.weight: Font.Medium
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }

            Item { Layout.preferredHeight: 24 }
        }
    }

    Dialog {
        id: doneDialog
        anchors.centerIn: parent
        width: Math.min(window.width - 36, 350)
        modal: true
        title: "Отлично! ♥"
        standardButtons: Dialog.Ok

        background: Rectangle {
            color: "#22212E"
            radius: 24
            border.color: "#46405A"
            border.width: 1
        }

        Label {
            width: parent.width
            text: "Вы молодец! Если получилось не сразу — ничего страшного. Урок всегда можно пройти ещё раз."
            wrapMode: Text.WordWrap
            lineHeight: 1.3
            font.pixelSize: 17
            color: "#F2EEF8"
        }

        onAccepted: backToLessons()
    }
}
