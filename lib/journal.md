### What seems convenient about the ThemeData object? What seems complicated about it?
ThemeData seems convenient because you can set the styles throughout the page in one place and it's easier change the styles from one place in the future. it is slightly more complicated because the properties and setting names are fairly new to me for example seedColor. additionally because it is set in one place if you accidently set part of your code to a certain style you would have to go through that part of the code to figure out where you wrote the code to set it to that style.

### What do you think you need to consider as you design breakpoints for your app? What are different ways you can utilize the MediaQuery to adjust your widgets?

one of the things I thought would need more considerations when design breakpoints for my app would be to code for both width and height instead of just width because with my current code there is nothing stopping my hight from overflowing. Another thing to consider would be improper wrapping of letters in words. Some different ways you can utilize the MediaQuery to adjust your widgets would be to check for width and height that the sceen is and using different layouts or displaying different widgets based on the result you get back from the MediaQuery.

### Why are we using LayoutBuilder here instead of MediaQuery?

We are using LayoutBuilder here instead of MediaQuery because MediaQuery looks at the entire screen and LayoutBuilder uses context and context uses the parent container not the current context it is in and we are trying to targer the parent container and not the entire screen. (Important Side Note - I had to change the width requirement for phase three because my browser wasn't working for the 400px for some reason.)

