const header = document.querySelector('header');

window.addEventListener('scroll', () => {
    if (window.scrollY > 10) {
        header.classList.add('scrolled');
    } else {
        header.classList.remove('scrolled');
    }
});


const buttons = document.querySelectorAll('.category-btn');
buttons.forEach(button => {

    button.addEventListener('click', () => {
        let category = button.innerText;

        if (category === 'Subscription & Future Updates') {
            pass;
        }
        else if (category === 'Features & Functionality') {
            const myElement = document.querySelector('.faq-content');
            myElement.innerHTML = '';

            const details = document.createElement('details');
            details.classList.add('faq-item');
            const summary = document.createElement('summary');
            summary.classList.add('faq-question');
            summary.innerText = 'What features are included in the subscription?';
            const answer = document.createElement('div');
            answer.classList.add('faq-answer');
            answer.innerText = 'Our subscription includes a wide range of features such as access to exclusive content, priority customer support, early access to new releases, and much more. We are constantly adding new features to enhance your experience.';
            details.appendChild(summary);
            details.appendChild(answer);
            myElement.appendChild(details);

            const details2 = document.createElement('details');
            details2.classList.add('faq-item');
            const summary2 = document.createElement('summary');
            summary2.classList.add('faq-question');
            summary2.innerText = 'Is there a mobile app available?';
            const answer2 = document.createElement('div');
            answer2.classList.add('faq-answer');
            answer2.innerText = 'Yes, we have a mobile app available for both iOS and Android devices. You can download it from the App Store or Google Play Store to access your subscription features on the go.';
            details2.appendChild(summary2);
            details2.appendChild(answer2);
            myElement.appendChild(details2);

            const details3 = document.createElement('details');
            details3.classList.add('faq-item');
            const summary3 = document.createElement('summary');
            summary3.classList.add('faq-question');
            summary3.innerText = 'Can I share my subscription with family members?';
            const answer3 = document.createElement('div');
            answer3.classList.add('faq-answer');
            answer3.innerText = 'Yes, we offer a family sharing option that allows you to share your subscription with up to 5 family members. Each member will have their own account and access to the subscription features.';
            details3.appendChild(summary3);
            details3.appendChild(answer3);
            myElement.appendChild(details3);
        }
        else if (category === 'Course Content & Curriculum') {
            const myElement = document.querySelector('.faq-content');
            myElement.innerHTML = '';

            const details = document.createElement('details');
            details.classList.add('faq-item');
            const summary = document.createElement('summary');
            summary.classList.add('faq-question');
            summary.innerText = 'What courses are included in the subscription?';
            const answer = document.createElement('div');
            answer.classList.add('faq-answer');
            answer.innerText = 'Our subscription includes access to a wide variety of courses across different subjects and skill levels. We regularly update our course catalog with new content, so you will always have something new to learn.';
            details.appendChild(summary);
            details.appendChild(answer);
            myElement.appendChild(details);

            const details2 = document.createElement('details');
            details2.classList.add('faq-item');
            const summary2 = document.createElement('summary');
            summary2.classList.add('faq-question');
            summary2.innerText = 'Are the courses self-paced?';
            const answer2 = document.createElement('div');
            answer2.classList.add('faq-answer');
            answer2.innerText = 'Yes, all of our courses are self-paced, allowing you to learn at your own speed and on your own schedule. You can start and stop courses as needed, and you will have lifetime access to the course materials.';
            details2.appendChild(summary2);
            details2.appendChild(answer2);
            myElement.appendChild(details2);

            const details3 = document.createElement('details');
            details3.classList.add('faq-item');
            const summary3 = document.createElement('summary');
            summary3.classList.add('faq-question');
            summary3.innerText = 'Do you offer certifications upon course completion?';
            const answer3 = document.createElement('div');
            answer3.classList.add('faq-answer');
            answer3.innerText = 'Yes, we offer certifications for many of our courses. Upon successful completion of a course, you will receive a certificate that you can share on your resume or LinkedIn profile to showcase your new skills.';
            details3.appendChild(summary3);
            details3.appendChild(answer3);
            myElement.appendChild(details3);
        }
        else if (category === 'Account Management') {
            const myElement = document.querySelector('.faq-content');
            myElement.innerHTML = '';

            const details = document.createElement('details');
            details.classList.add('faq-item');
            const summary = document.createElement('summary');
            summary.classList.add('faq-question');
            summary.innerText = 'How do I create an account?';
            const answer = document.createElement('div');
            answer.classList.add('faq-answer');
            answer.innerText = 'To create an account, simply click on the "Sign Up" button on our homepage and follow the prompts to enter your information and set up your account.';
            details.appendChild(summary);
            details.appendChild(answer);
            myElement.appendChild(details);

            const details2 = document.createElement('details');
            details2.classList.add('faq-item');
            const summary2 = document.createElement('summary');
            summary2.classList.add('faq-question');
            summary2.innerText = 'How do I reset my password?';
            const answer2 = document.createElement('div');
            answer2.classList.add('faq-answer');
            answer2.innerText = 'If you forget your password, you can reset it by clicking on the "Forgot Password" link on the login page. Follow the instructions to receive a password reset email and create a new password.';
            details2.appendChild(summary2);
            details2.appendChild(answer2);
            myElement.appendChild(details2);

            const details3 = document.createElement('details');
            details3.classList.add('faq-item');
            const summary3 = document.createElement('summary');
            summary3.classList.add('faq-question');
            summary3.innerText = 'How do I update my account information?';
            const answer3 = document.createElement('div');
            answer3.classList.add('faq-answer');
            answer3.innerText = 'To update your account information, log in to your account and go to the "Account Settings" page. From there, you can update your personal information, payment details, and other account preferences.';
            details3.appendChild(summary3);
            details3.appendChild(answer3);
            myElement.appendChild(details3);
        }
        else if (category === 'Course Access & Technical Support') {
            const myElement = document.querySelector('.faq-content');
            myElement.innerHTML = '';
            const details = document.createElement('details');
            details.classList.add('faq-item');
            const summary = document.createElement('summary');
            summary.classList.add('faq-question');
            summary.innerText = 'How do I access the courses after subscribing?';
            const answer = document.createElement('div');
            answer.classList.add('faq-answer');
            answer.innerText = 'After subscribing, you can access the courses by logging into your account and navigating to the "My Courses" section. From there, you can select any course you have access to and start learning.';
            details.appendChild(summary);
            details.appendChild(answer);
            myElement.appendChild(details);

            const details2 = document.createElement('details');
            details2.classList.add('faq-item');
            const summary2 = document.createElement('summary');
            summary2.classList.add('faq-question');
            summary2.innerText = 'What should I do if I encounter technical issues?';
            const answer2 = document.createElement('div');
            answer2.classList.add('faq-answer');
            answer2.innerText = 'If you encounter any technical issues while using our platform, please contact our customer support team. You can reach them through the "Contact Us" page on our website or by emailing support@ourplatform.com.';
            details2.appendChild(summary2);
            details2.appendChild(answer2);
            myElement.appendChild(details2);

            const details3 = document.createElement('details');
            details3.classList.add('faq-item');
            const summary3 = document.createElement('summary');
            summary3.classList.add('faq-question');
            summary3.innerText = 'Can I access the courses on multiple devices?';
            const answer3 = document.createElement('div');
            answer3.classList.add('faq-answer');
            answer3.innerText = 'Yes, you can access the courses on multiple devices. Simply log in to your account on any device with internet access, and you will be able to access your courses and continue learning seamlessly.';
            details3.appendChild(summary3);
            details3.appendChild(answer3);
            myElement.appendChild(details3);
        }
        else if (category === 'Certification') {
            const myElement = document.querySelector('.faq-content');
            myElement.innerHTML = '';

            const details = document.createElement('details');
            details.classList.add('faq-item');
            const summary = document.createElement('summary');
            summary.classList.add('faq-question');
            summary.innerText = 'How do I earn a certificate?';
            const answer = document.createElement('div');
            answer.classList.add('faq-answer');
            answer.innerText = 'To earn a certificate, you need to successfully complete a course by finishing all the required lessons and assessments. Once you have completed the course, you will receive a certificate that you can download and share.';
            details.appendChild(summary);
            details.appendChild(answer);
            myElement.appendChild(details);

            const details2 = document.createElement('details');
            details2.classList.add('faq-item');
            const summary2 = document.createElement('summary');
            summary2.classList.add('faq-question');
            summary2.innerText = 'Are the certificates recognized by employers?';
            const answer2 = document.createElement('div');
            answer2.classList.add('faq-answer');
            answer2.innerText = 'Our certificates are designed to showcase your skills and knowledge gained from our courses. While they may not be accredited by a formal institution, many employers recognize the value of the skills demonstrated by our certificates. We recommend including them on your resume or LinkedIn profile to highlight your achievements.';
            details2.appendChild(summary2);
            details2.appendChild(answer2);
            myElement.appendChild(details2);

            const details3 = document.createElement('details');
            details3.classList.add('faq-item');
            const summary3 = document.createElement('summary');
            summary3.classList.add('faq-question');
            summary3.innerText = 'Can I share my certificate on social media?';
            const answer3 = document.createElement('div');
            answer3.classList.add('faq-answer');
            answer3.innerText = 'Yes, you can share your certificate on social media platforms. We provide options to share your achievements directly to LinkedIn, Facebook, Twitter, and other platforms to help you showcase your skills and accomplishments to your network.';
            details3.appendChild(summary3);
            details3.appendChild(answer3);
            myElement.appendChild(details3);
        }
        else {
            const myElement = document.querySelector('.faq-content');
            myElement.innerHTML = '';

            const details = document.createElement('details');
            details.classList.add('faq-item');
            const summary = document.createElement('summary');
            summary.classList.add('faq-question');
            summary.innerText = 'How do I earn a certificate?';
            const answer = document.createElement('div');
            answer.classList.add('faq-answer');
            answer.innerText = 'To earn a certificate, you need to successfully complete a course by finishing all the required lessons and assessments. Once you have completed the course, you will receive a certificate that you can download and share.';
            details.appendChild(summary);
            details.appendChild(answer);
            myElement.appendChild(details);

            const details2 = document.createElement('details');
            details2.classList.add('faq-item');
            const summary2 = document.createElement('summary');
            summary2.classList.add('faq-question');
            summary2.innerText = 'Are the certificates recognized by employers?';
            const answer2 = document.createElement('div');
            answer2.classList.add('faq-answer');
            answer2.innerText = 'Our certificates are designed to showcase your skills and knowledge gained from our courses. While they may not be accredited by a formal institution, many employers recognize the value of the skills demonstrated by our certificates. We recommend including them on your resume or LinkedIn profile to highlight your achievements.';
            details2.appendChild(summary2);
            details2.appendChild(answer2);
            myElement.appendChild(details2);

            const details3 = document.createElement('details');
            details3.classList.add('faq-item');
            const summary3 = document.createElement('summary');
            summary3.classList.add('faq-question');
            summary3.innerText = 'Can I share my certificate on social media?';
            const answer3 = document.createElement('div');
            answer3.classList.add('faq-answer');
            answer3.innerText = 'Yes, you can share your certificate on social media platforms. We provide options to share your achievements directly to LinkedIn, Facebook, Twitter, and other platforms to help you showcase your skills and accomplishments to your network.';
            details3.appendChild(summary3);
            details3.appendChild(answer3);
            myElement.appendChild(details3);
        }
    });
})




// Function to toggle the menu when clicking the avatar
function toggleProfileMenu(event) {
    // Stop the click from bubbling up to the document
    event.stopPropagation();

    const menu = document.getElementById("profileMenu");
    menu.classList.toggle("show");
}

// Close the menu if the user clicks anywhere else on the screen
document.addEventListener("click", function (event) {
    const menu = document.getElementById("profileMenu");

    // If the menu is currently showing AND the click was outside the menu...
    if (menu.classList.contains("show") && !menu.contains(event.target)) {
        menu.classList.remove("show"); // Hide it
    }
});


function toggleTheme() {
    const currentTheme = document.documentElement.getAttribute('data-theme');

    // Flip it
    const newTheme = currentTheme === 'dark' ? 'light' : 'dark';

    document.documentElement.setAttribute('data-theme', newTheme);
    localStorage.setItem('theme', newTheme);

    // 4. Target your elements
    // Assuming you wrapped your text in <span class="theme-text"> like before!
    let textElement = document.querySelector('.themeSwitch');
    let imageElement = document.querySelector('.main-image');

    // 5. Update text and image based strictly on the NEW theme
    if (newTheme === 'dark') {
        textElement.innerText = 'Light Mode';
        imageElement.setAttribute('src', '/BUF/lightimage.png');
    } else {
        textElement.innerText = 'Dark Mode';
        imageElement.setAttribute('src', '/BUF/darkimage.png');
    }
}





fetch("/BUF/checkSession.jsp")
    .then(res => res.json())
    .then(data => {

        if (data.status === "NOT_LOGGED_IN") {
            document.getElementById("username").innerText = '-----.------';
            document.getElementById("useremail").innerText = '-----.-----';
            return;
        }
		else{
	        document.getElementById("username").innerText = data.name.toUpperCase();
	        document.getElementById("useremail").innerText = data.email;
			document.getElementById("avatarimg1").setAttribute("src", "/BUF/avatar.jpg");
			document.getElementById("avatarimg2").setAttribute("src", "/BUF/avatar.jpg");
		}
    })
    .catch(err => {
        console.error("Session check failed:", err);
    });