# acceleracers_app

Project Organization:

![alt text](image-1.png)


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




