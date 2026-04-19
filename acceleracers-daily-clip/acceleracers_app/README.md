# acceleracers_app

Project Organization:

 lib/
  ├── main.dart               
  ├── helper.dart            
  ├── screens/
  │   ├── daily_clip_screen.dart   
  │   └── calendar_screen.dart   
  └── services/
      └── storage_service.dart  
 Assets
    ├── clips.json
    └── clips
          ├── clip_001.mp4       
          ├── clip_002.mp4            
          └── etc, 


main: Home page and entry point
helper Utility: day of year calculation into int

screens:
    -daily clip screen plays the daily clip or clip of passed int
    -calander screen is a calander showing watch history

Services: Persistant layer to track watched days.

Assets:
clips.json : bundled asset that lists objects maping day of year video file and title
looks something like this:
![alt text](image.png)

clips: a folder of mp4 files

Architecture:
I had planned to use provider but the project was simpler in scope than i had thought, so i just used flutters StatefulWidget and set state with no state management framework.




