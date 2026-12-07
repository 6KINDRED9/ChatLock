# ChatLock

**Can't flame if you can't type.**

ChatLock blocks the Enter key while League of Legends is the active window, so the chat box never opens. It's for players who keep typing things in chat they regret, and who already know that muting everyone doesn't fix it.

[العربي تحت ⬇](#العربي) · [☕ Support ChatLock](https://streamlabs.com/naruto_1v9/tip)

---

## Why muting doesn't work

`/mute all` and hiding chat block what other players send you. They don't stop what *you* send. The trigger is usually a teammate's mistake on screen, not something they typed, so the urge to type is still there.

The urge also only lasts seconds, and turning chat back on takes one second. ChatLock is built so that turning it off takes longer than the anger lasts.

## What it does

- Blocks **Enter** and **Numpad Enter**, including **Shift+Enter** (all chat), only while one of these is the active window:
  - `League of Legends.exe` (in game)
  - `LeagueClientUx.exe` (the client: champ select and the post-game lobby)
- The rest of Windows works normally.
- Works for every League account on the PC.
- Starts with Windows and has no tray icon.
- Two small scripts watch each other. Close one and it comes back within a second. Close both and they come back within a minute.

## What it does NOT do

- It doesn't read or write game memory.
- It doesn't inject anything into the game.
- It doesn't send keystrokes or automate any gameplay.

All it does is ask Windows "is the active window League?" and, if so, drop the Enter key before it reaches the game. It uses AutoHotkey's standard keyboard hook, the same kind of hook keyboard and mouse software uses.

## Ban risk (read this)

No third-party tool has official approval from Riot, and this one doesn't either.

When Vanguard came to League, a Riot developer [said](https://devtrackers.gg/leagueoflegends/p/1aafced8-dev-vanguard-x-lol) that non-malicious AutoHotkey use should be fine and that they ban cheat scripts, not AutoHotkey itself. They also said long-term compatibility can't be guaranteed.

**Test it on your own account first. Use it at your own risk.**

## Install

**Requirements:** Windows 10 or 11, an administrator account, and winget (built into Windows 10/11). If you already have AutoHotkey v2 installed, winget isn't needed.

1. Download `ChatLock-v1.0.0.zip` from [Releases](../../releases), or use **Code → Download ZIP**.
2. **Extract** the zip. Don't run it from inside the zip.
3. Double-click **`Install ChatLock.bat`** and accept the administrator prompt.
4. If Windows shows a warning, click **More info → Run anyway**. The scripts are short and you can read them first.
5. Press Enter to confirm, then wait for **DONE**.

The installer:
- installs AutoHotkey v2 with winget if it's missing (it's free and open source)
- copies the scripts to `C:\ProgramData\ChatLock`
- adds two scheduled tasks under `\ChatLock\` in Task Scheduler

**Test it:** open the Practice Tool and press Enter. The chat box should not open.

## Uninstall (15-minute cooldown)

Double-click **`Uninstall ChatLock.bat`**. A 15-minute countdown starts, and closing the window cancels it. When the countdown ends, ChatLock is removed completely.

The cooldown is on purpose. If you really want ChatLock gone, 15 minutes is nothing. If you're mid-game and angry, the game will be over first.

**Manual removal:**
1. Task Scheduler → Task Scheduler Library → `ChatLock` → delete `Main` and `Guard`.
2. Task Manager → end every `AutoHotkey64.exe`.
3. Delete `C:\ProgramData\ChatLock`.

AutoHotkey itself stays installed. You can remove it from **Settings → Apps** if you want.

## Side effects

- Messages to friends from the League client won't send with Enter either. Use Discord.
- You can't type in champ select.

## Files

| File | What it is |
|---|---|
| `Install ChatLock.bat` | Asks for admin rights and runs the installer |
| `Uninstall ChatLock.bat` | Asks for admin rights and runs the uninstaller |
| `scripts/lock.ahk` | Blocks Enter in League and keeps the guard alive |
| `scripts/guard.ahk` | Keeps the lock alive |
| `scripts/install.ps1` | The installer |
| `scripts/uninstall.ps1` | The uninstaller with the 15-minute cooldown |

---

## العربي

**مش هتعرف تشتم لو مش قادر تكتب.**

ChatLock بيقفل زرار Enter وإنت جوه League of Legends، فخانة الشات مش بتفتح أصلًا. معمول للناس اللي بيكتبوا في الشات حاجات بيندموا عليها، وجربوا الميوت ومنفعش.

**ليه الميوت مش بيحل المشكلة؟** الميوت بيقفل اللي الناس بتبعتهولك، لكن مش بيقفل اللي إنت بتكتبه. واللي بيعصبك أصلًا هو الغلطة اللي بتشوفها في الماتش، مش الشات. وكمان العصبية بتستمر ثواني، وفتح الشات تاني بياخد ثانية. ChatLock معمول بحيث إن قفله ياخد وقت أطول من العصبية نفسها.

**بيعمل إيه:**
- بيقفل Enter (لوحده أو مع Shift) جوه اللعبة وجوه الكلاينت، يعني الشامب سيليكت واللوبي اللي بعد الماتش.
- باقي الجهاز شغال عادي، والقفل شغال على كل الأكاونتات.
- بيشتغل لوحده مع الويندوز ومالوش أيقونة. ولو قفلته، بيرجع لوحده.

**مش بيعمل إيه:** مش بيقرا ولا بيكتب في رام اللعبة، ومش بيبعت للعبة أي ضغطات، ومش بيلعب بدالك في أي حاجة.

**الباند:** مفيش أي برنامج خارجي واخد موافقة رسمية من Riot. واحد من مطوري Riot قال إن استخدام AutoHotkey في حاجات مش غش المفروض يكون عادي، بس مفيش ضمان. **جربه على أكاونتك الأول، واستخدامه على مسؤوليتك.**

**التسطيب:**
1. نزّل الملف من [Releases](../../releases) واعمله Extract.
2. دوس دبل كليك على `Install ChatLock.bat` ووافق على صلاحيات الأدمن.
3. لو الويندوز طلّع تحذير، دوس More info وبعدها Run anyway.
4. دوس Enter عشان تأكد، واستنى لحد ما يظهر DONE.

جربه: افتح Practice Tool ودوس Enter. المفروض الشات ميفتحش.

**الشيل:** دوس دبل كليك على `Uninstall ChatLock.bat`. هيبدأ عداد 15 دقيقة، ولو قفلت الشباك قبل ما العداد يخلص الشيل بيتلغي. الانتظار ده مقصود: اللي عايز يشيله بجد مش هتفرق معاه ربع ساعة، واللي متعصب في نص ماتش، الماتش هيخلص قبل العداد.

**ملحوظة:** رسايل صحابك من الكلاينت مش هتتبعت بـ Enter برضه، فاتكلموا على ديسكورد.

**الدعم:** ChatLock مجاني وهيفضل مجاني. لو ساعدك وحابب تدعمه، تقدر من هنا: [☕ ادعم ChatLock](https://streamlabs.com/naruto_1v9/tip)

---

## Support

ChatLock is free and will stay free. If it helped you and you want to say thanks, you can [☕ support it here](https://streamlabs.com/naruto_1v9/tip).

## License

[MIT](LICENSE)

## Disclaimer

ChatLock isn't endorsed by Riot Games and doesn't reflect the views or opinions of Riot Games or anyone officially involved in producing or managing Riot Games properties. Riot Games, and all associated properties are trademarks or registered trademarks of Riot Games, Inc.
