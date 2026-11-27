### What seems convenient about the ThemeData object? What seems complicated about it?
ThemeData seems convenient because you can set the styles throughout the page in one place and it's easier change the styles from one place in the future. it is slightly more complicated because the properties and setting names are fairly new to me for example seedColor. additionally because it is set in one place if you accidently set part of your code to a certain style you would have to go through that part of the code to figure out where you wrote the code to set it to that style.

### What do you think you need to consider as you design breakpoints for your app? What are different ways you can utilize the MediaQuery to adjust your widgets?

one of the things I thought would need more considerations when design breakpoints for my app would be to code for both width and height instead of just width because with my current code there is nothing stopping my hight from overflowing. Another thing to consider would be improper wrapping of letters in words. Some different ways you can utilize the MediaQuery to adjust your widgets would be to check for width and height that the sceen is and using different layouts or displaying different widgets based on the result you get back from the MediaQuery.

### Why are we using LayoutBuilder here instead of MediaQuery?

We are using LayoutBuilder here instead of MediaQuery because MediaQuery looks at the entire screen and LayoutBuilder uses context and context uses the parent container not the current context it is in and we are trying to targer the parent container and not the entire screen. (Important Side Note - I had to change the width requirement for phase three because my browser wasn't working for the 400px for some reason.)

### Would you prefer utilizing ThemeData for specialized widgets like this, or directly hard-coding values in the widgets? What would be the downside of each?

I would prefer to use ThemeData for widgets if the style itself aren't of significance to a code but would prefer to use hard coding when the style doesn't have any uses besides making it look better. the downsides of ThemeData would be that while you can use it for multiple things you if you make any change into it you have to take into account that other places may be using the same ThemeData and how it would effect other parts of your code. Additionally the downsides of hard coding is also the same fact where you would have to change every single style in the code if you had to mass change some style. Another downside that hard coding has is that with longer codes it would be harder to track down what may be affecting parts of your code if a parent style doen't match the childs.
