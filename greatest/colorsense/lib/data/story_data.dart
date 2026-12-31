import 'package:material_ui/material_ui.dart';
import '../models/story.dart';

final List<EmotionStory> kEmotionStories = [
  EmotionStory(
    id: 'happy',
    title: "Mia's Sunny Picnic",
    emotionName: 'Happy',
    emoji: '😊',
    color: Color(0xFFFFD966),
    darkColor: Color(0xFFF4A900),
    sceneType: 'park',
    characterName: 'Mia',
    characterEmoji: '🐰',
    chapters: [
      StoryChapter(
        title: 'Chapter 1: A Sunny Morning',
        narration:
            'It was a bright, sunny morning in the park. Mia the bunny spread a red picnic blanket under a big tree. Birds were singing, and the flowers smelled sweet. Then she saw her friend Pip looking around alone.',
        characterLine: 'What a beautiful day! Oh, there is Pip!',
        mood: 'happy',
        prompt: 'Mia sees her friend coming. What should she do?',
        choices: [
          StoryChoice(
            text: 'Wave and smile big',
            response: 'Mia waved her paws and gave her biggest smile. Pip saw her and ran over with a giggle.',
            responseLine: 'I am so happy you are here!',
            nextChapter: 1,
          ),
          StoryChoice(
            text: 'Share her snacks',
            response: "Mia opened her picnic basket and called Pip over to share. Pip's eyes lit up.",
            responseLine: "Let's enjoy this together!",
            nextChapter: 1,
          ),
        ],
      ),
      StoryChapter(
        title: 'Chapter 2: The Friendship Mission',
        narration:
            'Pip sat down on the blanket, but he looked a little quiet. He had dropped his favorite ball and it rolled into the bushes. Mia wanted to help her friend.',
        characterLine: "Don't worry Pip, I can help!",
        mood: 'happy',
        mission: FriendshipMission(
          title: 'Friendship Mission: Help Pip',
          description: 'Pip lost his ball in the bushes. How can Mia be a good friend?',
          options: ['Help Pip look for the ball', 'Tell Pip to forget it', 'Get the ball together as a team'],
          helpfulIndex: 2,
          successResponse:
              'Mia and Pip searched together and found the ball behind a bush! Working as a team made them both laugh. Pip felt so thankful to have a kind friend like Mia.',
          successLine: 'We found it together!',
        ),
        choices: [
          StoryChoice(text: 'Continue', response: '', responseLine: '', nextChapter: 2),
        ],
      ),
      StoryChapter(
        title: 'Chapter 3: A Happy Choice',
        narration:
            'With the ball found, the picnic was even more fun. The sun was shining and music played from a nearby radio. Mia felt her happy heart bouncing.',
        characterLine: 'This day keeps getting better!',
        mood: 'excited',
        prompt: 'How should Mia and Pip end the day?',
        choices: [
          StoryChoice(
            text: 'Have a dance party',
            response: 'Mia and Pip danced on the grass, spinning and laughing until they fell down giggling.',
            responseLine: 'Dancing with friends is the best!',
            nextChapter: 3,
          ),
          StoryChoice(
            text: 'Make a thank-you card',
            response: 'Mia and Pip made a little thank-you card for each other using flowers and leaves.',
            responseLine: 'I am glad we are friends!',
            nextChapter: 4,
          ),
        ],
      ),
      StoryChapter(
        title: 'Ending: The Joyful Dance',
        narration:
            'Mia and Pip danced under the sunny sky, their laughter floating through the park. The happy day became a memory they would always treasure. Sharing joy made their friendship shine even brighter.',
        characterLine: 'Today was the happiest day!',
        mood: 'happy',
        endingLabel: 'Joyful Friends Ending',
      ),
      StoryChapter(
        title: 'Ending: The Thankful Heart',
        narration:
            'Mia and Pip exchanged their handmade cards and gave each other a big hug. They learned that saying thank you and being kind makes happiness grow. Their hearts felt warm and full.',
        characterLine: 'Being kind makes me so happy!',
        mood: 'happy',
        endingLabel: 'Thankful Heart Ending',
      ),
    ],
  ),

  EmotionStory(
    id: 'sad',
    title: 'Leo and the Lost Balloon',
    emotionName: 'Sad',
    emoji: '😢',
    color: Color(0xFF90CAF9),
    darkColor: Color(0xFF3D8BD9),
    sceneType: 'sunset',
    characterName: 'Leo',
    characterEmoji: '🦁',
    chapters: [
      StoryChapter(
        title: 'Chapter 1: The Balloon Flies Away',
        narration:
            'Leo the lion was walking home at sunset with his shiny blue balloon. A sudden breeze whooshed by, and the balloon slipped from his paw and floated up into the sky.',
        characterLine: 'Oh no... my balloon is gone.',
        mood: 'sad',
        prompt: 'Leo feels sad. What can he do first?',
        choices: [
          StoryChoice(
            text: 'Take deep breaths',
            response: 'Leo sat down and took three slow, deep breaths. The sad feeling became a little softer.',
            responseLine: 'Breathing helps me feel calmer.',
            nextChapter: 1,
          ),
          StoryChoice(
            text: 'Tell someone how he feels',
            response: 'Leo told his friend Maya, "I feel sad because my balloon flew away." Maya listened carefully.',
            responseLine: 'It helps to say how I feel.',
            nextChapter: 1,
          ),
        ],
      ),
      StoryChapter(
        title: 'Chapter 2: The Friendship Mission',
        narration:
            'Maya saw Leo was upset. She wanted to help but was not sure what would make him feel better. Leo needed a caring friend.',
        characterLine: 'I miss my balloon...',
        mood: 'sad',
        mission: FriendshipMission(
          title: 'Friendship Mission: Cheer Up Leo',
          description: 'Leo is feeling sad. How can Maya be a good friend?',
          options: ['Sit with him and listen', 'Laugh at the balloon', 'Draw a picture together'],
          helpfulIndex: 0,
          successResponse:
              'Maya sat beside Leo and listened. She said, "It is okay to feel sad." Leo felt understood and not so alone anymore. A kind friend made a big difference.',
          successLine: 'Thank you for staying with me.',
        ),
        choices: [
          StoryChoice(text: 'Continue', response: '', responseLine: '', nextChapter: 2),
        ],
      ),
      StoryChapter(
        title: 'Chapter 3: A New Idea',
        narration:
            'Leo still missed his balloon, but he felt lighter with Maya by his side. The sunset painted the sky with pretty colors, reminding him of his balloon.',
        characterLine: 'Maybe I can make something new.',
        mood: 'calm',
        prompt: 'What should Leo do next?',
        choices: [
          StoryChoice(
            text: 'Make a new paper balloon',
            response: 'Leo and Maya folded paper and made a colorful paper balloon together.',
            responseLine: 'We made something special!',
            nextChapter: 3,
          ),
          StoryChoice(
            text: 'Draw the balloon memory',
            response: 'Leo drew a picture of his blue balloon floating in the sunset sky.',
            responseLine: 'I can keep the memory forever.',
            nextChapter: 4,
          ),
        ],
      ),
      StoryChapter(
        title: 'Ending: A New Beginning',
        narration:
            'Leo held the paper balloon and smiled. It was not the same as the old one, but making it with a friend felt special. Leo learned that sad feelings can soften when you let others help.',
        characterLine: 'I feel better with my friend.',
        mood: 'happy',
        endingLabel: 'Hopeful Heart Ending',
      ),
      StoryChapter(
        title: 'Ending: The Sweet Memory',
        narration:
            'Leo hung his drawing on the wall. Every time he saw it, he remembered the fun he had with his balloon. He learned it is okay to feel sad and that happy memories can stay with us.',
        characterLine: 'My memories make me smile.',
        mood: 'calm',
        endingLabel: 'Warm Memory Ending',
      ),
    ],
  ),

  EmotionStory(
    id: 'angry',
    title: "Rex's Tumbled Tower",
    emotionName: 'Angry',
    emoji: '😠',
    color: Color(0xFFFF8A80),
    darkColor: Color(0xFFE04A4A),
    sceneType: 'playroom',
    characterName: 'Rex',
    characterEmoji: '🦊',
    chapters: [
      StoryChapter(
        title: 'Chapter 1: Crash!',
        narration:
            'Rex the fox spent a long time building a tall block tower in the playroom. Just as he placed the last block, his little brother bumped the table and the tower crashed down.',
        characterLine: 'I worked so hard on that!',
        mood: 'angry',
        prompt: 'Rex feels angry. What is a good choice?',
        choices: [
          StoryChoice(
            text: 'Count to five slowly',
            response: 'Rex clenched his paws, then counted to five. His body started to relax.',
            responseLine: 'Counting helps me calm down.',
            nextChapter: 1,
          ),
          StoryChoice(
            text: 'Use calm words',
            response: 'Rex took a breath and said, "I feel angry because my tower fell."',
            responseLine: 'Using words helps me.',
            nextChapter: 1,
          ),
        ],
      ),
      StoryChapter(
        title: 'Chapter 2: The Friendship Mission',
        narration:
            "Rex's little brother looked worried. He did not mean to break the tower. Rex had a chance to be a kind big brother.",
        characterLine: 'He looks sorry...',
        mood: 'angry',
        mission: FriendshipMission(
          title: 'Friendship Mission: Fix It Together',
          description: "Rex's brother feels bad. How can Rex be a good brother and friend?",
          options: ['Say "It\'s okay, let\'s rebuild"', 'Yell louder', 'Walk away and never play'],
          helpfulIndex: 0,
          successResponse:
              'Rex said, "It\'s okay. Let\'s rebuild it together." His brother smiled with relief. They started stacking blocks side by side.',
          successLine: "Let's build it together!",
        ),
        choices: [
          StoryChoice(text: 'Continue', response: '', responseLine: '', nextChapter: 2),
        ],
      ),
      StoryChapter(
        title: 'Chapter 3: Building Again',
        narration:
            'The new tower was growing. Rex felt proud that he calmed down and chose kindness. His brother was being extra careful this time.',
        characterLine: 'We make a great team!',
        mood: 'calm',
        prompt: 'How should they finish building?',
        choices: [
          StoryChoice(
            text: 'Build the tallest tower ever',
            response: 'They stacked block after block until the tower was taller than before!',
            responseLine: 'Wow, we did it!',
            nextChapter: 3,
          ),
          StoryChoice(
            text: 'Build a rainbow tower',
            response: 'They sorted the blocks by color and built a beautiful rainbow tower together.',
            responseLine: "It's even better than before!",
            nextChapter: 4,
          ),
        ],
      ),
      StoryChapter(
        title: 'Ending: The Tallest Teamwork',
        narration:
            'The tower stood tall and strong. Rex learned that feeling angry is okay, but calming down and working together can turn a bad moment into a great one.',
        characterLine: 'I am glad we worked together!',
        mood: 'happy',
        endingLabel: 'Teamwork Ending',
      ),
      StoryChapter(
        title: 'Ending: The Rainbow Tower',
        narration:
            'The rainbow tower sparkled with colors. Rex smiled at his brother. He learned that kindness can rebuild more than just blocks — it can rebuild happy feelings too.',
        characterLine: 'Our rainbow tower is amazing!',
        mood: 'happy',
        endingLabel: 'Rainbow Kindness Ending',
      ),
    ],
  ),

  EmotionStory(
    id: 'scared',
    title: 'Ollie and the Stormy Night',
    emotionName: 'Scared',
    emoji: '😨',
    color: Color(0xFFCE93D8),
    darkColor: Color(0xFF8E5AA3),
    sceneType: 'bedroom',
    characterName: 'Ollie',
    characterEmoji: '🦉',
    chapters: [
      StoryChapter(
        title: 'Chapter 1: The Big Boom',
        narration:
            'Night time came and Ollie the owl snuggled in bed. Suddenly, a loud BOOM of thunder shook the window. The room felt too dark and scary.',
        characterLine: 'That thunder is so loud!',
        mood: 'scared',
        prompt: 'Ollie feels scared. What can he do?',
        choices: [
          StoryChoice(
            text: 'Hug a teddy bear',
            response: 'Ollie hugged his soft teddy bear tight. It felt warm and cozy.',
            responseLine: 'My teddy makes me feel safe.',
            nextChapter: 1,
          ),
          StoryChoice(
            text: 'Call a grown-up',
            response: 'Ollie called for Mom. She came in right away with a kind smile.',
            responseLine: 'I feel better when you are here.',
            nextChapter: 1,
          ),
        ],
      ),
      StoryChapter(
        title: 'Chapter 2: The Friendship Mission',
        narration:
            "Ollie's little sister peeked into the room. She was scared of the thunder too. Now Ollie could be brave and help someone else.",
        characterLine: 'You are scared too? Come here.',
        mood: 'scared',
        mission: FriendshipMission(
          title: 'Friendship Mission: Be Brave Together',
          description: "Ollie's sister is scared of the storm. How can Ollie help her feel safe?",
          options: ['Invite her to cuddle up', 'Tell her storms are scary, hide alone', 'Sing a gentle song together'],
          helpfulIndex: 2,
          successResponse:
              'Ollie and his sister sang a soft, gentle song together. With every verse, the storm felt less scary. Being brave together made them both feel safe.',
          successLine: 'We are brave together!',
        ),
        choices: [
          StoryChoice(text: 'Continue', response: '', responseLine: '', nextChapter: 2),
        ],
      ),
      StoryChapter(
        title: 'Chapter 3: The Storm Passes',
        narration:
            'The thunder grew quieter and the rain turned into a soft pitter-patter. Ollie felt calmer. He realized he was braver than he thought.',
        characterLine: 'The storm is going away.',
        mood: 'calm',
        prompt: 'What should Ollie do now?',
        choices: [
          StoryChoice(
            text: 'Look at the stars',
            response: 'Ollie peeked out the window and saw twinkling stars appearing in the sky.',
            responseLine: 'The stars are so pretty!',
            nextChapter: 3,
          ),
          StoryChoice(
            text: 'Snuggle and rest',
            response: 'Ollie snuggled under the blanket with his teddy and his sister and felt cozy and safe.',
            responseLine: 'I feel safe and sleepy now.',
            nextChapter: 4,
          ),
        ],
      ),
      StoryChapter(
        title: 'Ending: Brave Star Watcher',
        narration:
            'Ollie watched the stars sparkle after the storm. He learned that even when things feel scary, the scary feeling can pass. Being brave and helping others made him feel proud.',
        characterLine: 'I was scared, but I was brave too!',
        mood: 'happy',
        endingLabel: 'Brave Star Ending',
      ),
      StoryChapter(
        title: 'Ending: Safe and Cozy',
        narration:
            'Ollie drifted off to sleep feeling warm and safe. He learned that asking for comfort and caring for others can make scary times easier. Tomorrow would be a bright new day.',
        characterLine: 'Safe, cozy, and loved.',
        mood: 'calm',
        endingLabel: 'Cozy Comfort Ending',
      ),
    ],
  ),

  EmotionStory(
    id: 'surprised',
    title: "Pip's Mystery Box",
    emotionName: 'Surprised',
    emoji: '😲',
    color: Color(0xFFFFCC80),
    darkColor: Color(0xFFF08A24),
    sceneType: 'backyard',
    characterName: 'Pip',
    characterEmoji: '🐼',
    chapters: [
      StoryChapter(
        title: 'Chapter 1: A Strange Box',
        narration:
            'Pip the panda found a colorful box in the backyard with a big ribbon on top. It had his name on it! He did not know who left it there.',
        characterLine: 'A box for me? Wow!',
        mood: 'surprised',
        prompt: 'Pip is surprised. What should he do?',
        choices: [
          StoryChoice(
            text: 'Open it slowly',
            response: 'Pip untied the ribbon and peeked inside carefully. There was something colorful!',
            responseLine: "Let's see what is inside...",
            nextChapter: 1,
          ),
          StoryChoice(
            text: "Guess what's inside",
            response: 'Pip guessed a ball, a book, maybe a kite! Then he opened it with a giggle.',
            responseLine: 'I did not expect that!',
            nextChapter: 1,
          ),
        ],
      ),
      StoryChapter(
        title: 'Chapter 2: The Friendship Mission',
        narration:
            "Inside the box were rainbow paints — but only three brushes. Pip's two friends came over, and everyone wanted to paint. Pip had a choice to make.",
        characterLine: 'We need to share so everyone can paint!',
        mood: 'surprised',
        mission: FriendshipMission(
          title: 'Friendship Mission: Share the Surprise',
          description: 'There are not enough brushes for everyone. How can Pip be kind?',
          options: ['Take turns with the brushes', 'Keep all the brushes', 'Paint one big picture together'],
          helpfulIndex: 2,
          successResponse:
              'Pip suggested making one big picture together. Everyone took turns and added their own colors. The surprise gift became even more fun when shared!',
          successLine: 'Sharing makes it more fun!',
        ),
        choices: [
          StoryChoice(text: 'Continue', response: '', responseLine: '', nextChapter: 2),
        ],
      ),
      StoryChapter(
        title: 'Chapter 3: The Big Surprise',
        narration:
            'The friends painted together and made a beautiful rainbow garden. Then they heard a giggle behind the tree. It was Grandma — she left the surprise box!',
        characterLine: 'Grandma! It was you!',
        mood: 'excited',
        prompt: 'How should Pip thank Grandma?',
        choices: [
          StoryChoice(
            text: 'Give her a big hug',
            response: 'Pip ran to Grandma and gave her the biggest hug. Grandma smiled with joy.',
            responseLine: 'Thank you, Grandma!',
            nextChapter: 3,
          ),
          StoryChoice(
            text: 'Gift her the painting',
            response: 'Pip gave Grandma the rainbow painting they all made together. Her eyes sparkled.',
            responseLine: 'We made this for you!',
            nextChapter: 4,
          ),
        ],
      ),
      StoryChapter(
        title: 'Ending: The Surprise Hug',
        narration:
            "Pip learned that surprises can be wonderful, especially when you share them. Grandma's hug felt warm and happy. The mystery box brought everyone closer together.",
        characterLine: 'What a wonderful surprise!',
        mood: 'happy',
        endingLabel: 'Grateful Hug Ending',
      ),
      StoryChapter(
        title: 'Ending: The Surprise Gift',
        narration:
            'Grandma hung the painting in her room. Pip felt proud and happy. He learned that the best surprises are the ones you share with people you love.',
        characterLine: 'Sharing surprises is the best!',
        mood: 'loved',
        endingLabel: 'Shared Joy Ending',
      ),
    ],
  ),

  EmotionStory(
    id: 'excited',
    title: "Nia's Big Adventure Day",
    emotionName: 'Excited',
    emoji: '🤩',
    color: Color(0xFFFFAB91),
    darkColor: Color(0xFFFF6D4A),
    sceneType: 'carnival',
    characterName: 'Nia',
    characterEmoji: '🦄',
    chapters: [
      StoryChapter(
        title: 'Chapter 1: Carnival Day!',
        narration:
            'Nia the unicorn woke up buzzing with energy. Today was the day of the Rainbow Carnival! She could see bright tents and hear happy music from far away.',
        characterLine: "I can't wait to go!",
        mood: 'excited',
        prompt: 'Nia is so excited! What should she do first?',
        choices: [
          StoryChoice(
            text: 'Ride the merry-go-round',
            response: 'Nia hopped on the merry-go-round and giggled as it spun around in a blur of colors.',
            responseLine: 'Wheee! This is amazing!',
            nextChapter: 1,
          ),
          StoryChoice(
            text: 'Get a colorful balloon',
            response: 'Nia picked a shiny star-shaped balloon and bounced with joy.',
            responseLine: 'Look at my amazing balloon!',
            nextChapter: 1,
          ),
        ],
      ),
      StoryChapter(
        title: 'Chapter 2: The Friendship Mission',
        narration:
            'While exploring the carnival, Nia saw a little bunny who looked lost and worried. Nia was excited to play, but she also wanted to help.',
        characterLine: 'Oh no, that bunny looks lost!',
        mood: 'surprised',
        mission: FriendshipMission(
          title: 'Friendship Mission: Help the Lost Bunny',
          description: 'A little bunny looks lost at the carnival. How can Nia help?',
          options: ['Help the bunny find their grown-up', 'Keep playing and ignore it', 'Ask a helper for help together'],
          helpfulIndex: 2,
          successResponse:
              "Nia held the bunny's paw and together they found a carnival helper. Soon the bunny's parent came running over! The bunny was so relieved and thankful.",
          successLine: 'I am glad we helped!',
        ),
        choices: [
          StoryChoice(text: 'Continue', response: '', responseLine: '', nextChapter: 2),
        ],
      ),
      StoryChapter(
        title: 'Chapter 3: The Best Part',
        narration:
            "The bunny's family thanked Nia with a big smile. Nia felt excited and proud. The carnival was still full of fun things to do!",
        characterLine: 'Helping feels as good as playing!',
        mood: 'happy',
        prompt: 'How should Nia end her carnival day?',
        choices: [
          StoryChoice(
            text: 'Watch the fireworks',
            response: 'Nia watched colorful fireworks sparkle across the sky. It was magical!',
            responseLine: 'This is the best day ever!',
            nextChapter: 3,
          ),
          StoryChoice(
            text: 'Share a treat with new friends',
            response: 'Nia shared a big rainbow ice cream with the bunny and her friends.',
            responseLine: 'Everything is better with friends!',
            nextChapter: 4,
          ),
        ],
      ),
      StoryChapter(
        title: 'Ending: Fireworks of Joy',
        narration:
            "The fireworks burst into colors above the carnival. Nia's heart felt full of excitement and kindness. She learned that helping others can make a great day even greater.",
        characterLine: 'What an exciting, kind day!',
        mood: 'excited',
        endingLabel: 'Sparkling Joy Ending',
      ),
      StoryChapter(
        title: 'Ending: Sweet Friendship',
        narration:
            "Nia and her new friends laughed as they shared ice cream. The carnival was fun, but the new friendship was the best surprise of all. Nia's excited heart felt warm and happy.",
        characterLine: 'Friends make everything sweeter!',
        mood: 'happy',
        endingLabel: 'Sweet Friendship Ending',
      ),
    ],
  ),

  EmotionStory(
    id: 'calm',
    title: "Sam's Quiet Lake",
    emotionName: 'Calm',
    emoji: '😌',
    color: Color(0xFFA5D6A7),
    darkColor: Color(0xFF4E9E63),
    sceneType: 'lake',
    characterName: 'Sam',
    characterEmoji: '🐢',
    chapters: [
      StoryChapter(
        title: 'Chapter 1: By the Water',
        narration:
            'Sam the turtle sat by a quiet lake in the evening. The water was smooth like glass. Soft ripples moved slowly as the sky turned gentle shades of pink and blue.',
        characterLine: 'It feels so peaceful here.',
        mood: 'calm',
        prompt: 'Sam wants to feel even calmer. What can he do?',
        choices: [
          StoryChoice(
            text: 'Listen to the water',
            response: 'Sam closed his eyes and listened to the soft splash of the water. His breathing slowed down.',
            responseLine: 'I feel peaceful and relaxed.',
            nextChapter: 1,
          ),
          StoryChoice(
            text: 'Take slow breaths',
            response: 'Sam breathed in slowly... and out slowly. With each breath, his body felt lighter.',
            responseLine: 'Breathing slowly feels nice.',
            nextChapter: 1,
          ),
        ],
      ),
      StoryChapter(
        title: 'Chapter 2: The Friendship Mission',
        narration:
            "A little duckling waddled up looking worried. It had wandered away from its family and didn't know where to go. Sam wanted to help in a calm, gentle way.",
        characterLine: "It's okay, little one. I can help.",
        mood: 'calm',
        mission: FriendshipMission(
          title: 'Friendship Mission: Guide the Duckling',
          description: 'The duckling is lost and worried. How can Sam help?',
          options: ['Speak gently and help look', 'Tell it to go away', 'Stay calm and walk with it'],
          helpfulIndex: 2,
          successResponse:
              "Sam stayed calm and walked slowly with the duckling along the lake. Soon they heard quacking — it was the duckling's family! The duckling waddled back happily.",
          successLine: 'Staying calm helped us both.',
        ),
        choices: [
          StoryChoice(text: 'Continue', response: '', responseLine: '', nextChapter: 2),
        ],
      ),
      StoryChapter(
        title: 'Chapter 3: Peaceful Evening',
        narration:
            'The duckling was back with its family. Sam returned to his spot by the lake. The sky was now soft purple and the first stars appeared.',
        characterLine: 'What a peaceful evening.',
        mood: 'calm',
        prompt: 'How should Sam end his evening?',
        choices: [
          StoryChoice(
            text: 'Watch the stars appear',
            response: 'Sam watched the stars twinkle one by one. He felt calm and happy inside.',
            responseLine: 'The stars are so beautiful.',
            nextChapter: 3,
          ),
          StoryChoice(
            text: 'Sing a soft song',
            response: 'Sam hummed a soft, gentle song. The lake seemed to listen quietly.',
            responseLine: 'This song feels so calm.',
            nextChapter: 4,
          ),
        ],
      ),
      StoryChapter(
        title: 'Ending: Starlight Calm',
        narration:
            'Sam smiled under the starry sky. He learned that staying calm can help you and others too. The quiet lake, the stars, and a kind heart made the evening perfect.',
        characterLine: 'Calm feels wonderful.',
        mood: 'calm',
        endingLabel: 'Starlight Calm Ending',
      ),
      StoryChapter(
        title: 'Ending: The Gentle Song',
        narration:
            "Sam's gentle song floated over the lake like a soft breeze. He felt peaceful and proud that he helped the duckling. Calm kindness made the world feel safe and warm.",
        characterLine: 'A calm heart is a kind heart.',
        mood: 'calm',
        endingLabel: 'Gentle Song Ending',
      ),
    ],
  ),

  EmotionStory(
    id: 'silly',
    title: "Ziggy's Wacky Dance",
    emotionName: 'Silly',
    emoji: '🤪',
    color: Color(0xFF80DEEA),
    darkColor: Color(0xFF00A6B8),
    sceneType: 'playroom',
    characterName: 'Ziggy',
    characterEmoji: '🐵',
    chapters: [
      StoryChapter(
        title: 'Chapter 1: The Funny Song',
        narration:
            'Ziggy the monkey heard a funny song in the playroom. He started tapping his feet, then wiggling his arms, then spinning around like a noodle!',
        characterLine: 'Time for my wacky dance!',
        mood: 'silly',
        prompt: 'Ziggy is feeling silly. What should he do?',
        choices: [
          StoryChoice(
            text: 'Make a funny face',
            response: 'Ziggy crossed his eyes and puffed his cheeks. His friends burst out laughing!',
            responseLine: 'Haha! Look at this face!',
            nextChapter: 1,
          ),
          StoryChoice(
            text: 'Do a goofy dance',
            response: 'Ziggy did a wiggly, wobbly, super-goofy dance and everyone giggled.',
            responseLine: 'Wiggle, wobble, woohoo!',
            nextChapter: 1,
          ),
        ],
      ),
      StoryChapter(
        title: 'Chapter 2: The Friendship Mission',
        narration:
            'Ziggy noticed his friend Ellie sitting in the corner. She looked shy and was not laughing yet. Ziggy wanted to include her in the fun.',
        characterLine: 'Come play with us, Ellie!',
        mood: 'silly',
        mission: FriendshipMission(
          title: 'Friendship Mission: Include a Friend',
          description: 'Ellie feels left out. How can Ziggy be a silly, kind friend?',
          options: ['Invite her to dance together', 'Keep dancing alone', 'Make a friendly silly face for her'],
          helpfulIndex: 0,
          successResponse:
              'Ziggy reached out his hand and invited Ellie to dance. She giggled, joined in, and did her own funny move. Everyone cheered!',
          successLine: 'Yay, Ellie joined us!',
        ),
        choices: [
          StoryChoice(text: 'Continue', response: '', responseLine: '', nextChapter: 2),
        ],
      ),
      StoryChapter(
        title: 'Chapter 3: The Silliest Moment',
        narration:
            'Now everyone was dancing and laughing together. The playroom was full of giggles and happy wiggles. Ziggy wanted to make the moment extra special.',
        characterLine: "Let's make the silliest dance ever!",
        mood: 'silly',
        prompt: 'What should the friends do?',
        choices: [
          StoryChoice(
            text: 'Make a conga line',
            response: 'Ziggy led a silly conga line around the room. Ellie and the others followed, laughing loudly.',
            responseLine: 'Follow the silly leader!',
            nextChapter: 3,
          ),
          StoryChoice(
            text: 'Invent a new dance move',
            response: 'Everyone invented a funny dance move and named it after themselves. The "Ziggy Wiggle" was the funniest!',
            responseLine: "That's the Ziggy Wiggle!",
            nextChapter: 4,
          ),
        ],
      ),
      StoryChapter(
        title: 'Ending: The Giggle Parade',
        narration:
            'The silly conga line marched around the playroom until everyone fell in a giggly heap. Ziggy learned that being silly is even better when everyone is included.',
        characterLine: 'Best giggle parade ever!',
        mood: 'happy',
        endingLabel: 'Giggle Parade Ending',
      ),
      StoryChapter(
        title: 'Ending: The Ziggy Wiggle',
        narration:
            'The friends named their dance moves and laughed together. Ellie smiled big and felt included. Ziggy learned that silly fun and kindness make a perfect pair.',
        characterLine: 'Silly is better with friends!',
        mood: 'happy',
        endingLabel: 'Silly Team Ending',
      ),
    ],
  ),

  EmotionStory(
    id: 'proud',
    title: "Ava's Amazing Painting",
    emotionName: 'Proud',
    emoji: '😎',
    color: Color(0xFFFFF59D),
    darkColor: Color(0xFFD4A800),
    sceneType: 'artroom',
    characterName: 'Ava',
    characterEmoji: '🐱',
    chapters: [
      StoryChapter(
        title: 'Chapter 1: The Big Painting',
        narration:
            'Ava the cat worked all afternoon in the art room. She painted a big, colorful rainbow with flowers and a smiling sun. When she finished, she stepped back and looked at it.',
        characterLine: 'I made this all by myself!',
        mood: 'proud',
        prompt: 'Ava feels proud. What should she do first?',
        choices: [
          StoryChoice(
            text: 'Show it to her teacher',
            response: 'Ava showed her painting to her teacher. "You worked so hard!" the teacher said.',
            responseLine: 'I worked hard and it feels great!',
            nextChapter: 1,
          ),
          StoryChoice(
            text: 'Take a happy breath and smile',
            response: 'Ava took a deep breath, smiled, and said, "I did it!"',
            responseLine: 'I am proud of myself!',
            nextChapter: 1,
          ),
        ],
      ),
      StoryChapter(
        title: 'Chapter 2: The Friendship Mission',
        narration:
            'Ava noticed her friend Ben looking at his own painting with a frown. He felt like his painting was not good enough. Ava remembered how hard she worked and wanted to help.',
        characterLine: 'Your painting is special too, Ben!',
        mood: 'proud',
        mission: FriendshipMission(
          title: 'Friendship Mission: Encourage a Friend',
          description: 'Ben feels unsure about his art. How can Ava be a kind friend?',
          options: ['Point out something great in his art', 'Say "mine is better"', 'Help him add one more color'],
          helpfulIndex: 0,
          successResponse:
              "Ava said, \"I love the bright blue you used!\" Ben smiled and felt a little more confident. Ava's kind words helped him feel proud too.",
          successLine: 'Kind words can make others proud too!',
        ),
        choices: [
          StoryChoice(text: 'Continue', response: '', responseLine: '', nextChapter: 2),
        ],
      ),
      StoryChapter(
        title: 'Chapter 3: Sharing the Pride',
        narration:
            'Ben added a few more colors and smiled at his painting. Ava felt proud of her work and happy that she helped a friend feel good too.',
        characterLine: 'We both did great!',
        mood: 'happy',
        prompt: 'How should Ava celebrate?',
        choices: [
          StoryChoice(
            text: 'Hang both paintings up',
            response: 'Ava and Ben hung their paintings side by side on the wall.',
            responseLine: 'Look at our amazing art!',
            nextChapter: 3,
          ),
          StoryChoice(
            text: 'Make an art show',
            response: 'Ava and Ben made a mini art show and invited their class to see.',
            responseLine: 'Welcome to our art show!',
            nextChapter: 4,
          ),
        ],
      ),
      StoryChapter(
        title: 'Ending: Proud Together',
        narration:
            'The two paintings hung side by side, bright and beautiful. Ava learned that feeling proud is wonderful, and helping others feel proud is even better.',
        characterLine: 'We can be proud together!',
        mood: 'proud',
        endingLabel: 'Proud Together Ending',
      ),
      StoryChapter(
        title: 'Ending: The Little Art Show',
        narration:
            "Classmates clapped for Ava and Ben's art show. Both friends beamed with pride. Ava learned that sharing your hard work can inspire others too.",
        characterLine: 'Our hard work shines!',
        mood: 'proud',
        endingLabel: 'Shining Art Ending',
      ),
    ],
  ),

  EmotionStory(
    id: 'loved',
    title: "Momo's Warm Hug",
    emotionName: 'Loved',
    emoji: '🥰',
    color: Color(0xFFF48FB1),
    darkColor: Color(0xFFE04F80),
    sceneType: 'home',
    characterName: 'Momo',
    characterEmoji: '🐻',
    chapters: [
      StoryChapter(
        title: 'Chapter 1: Coming Home',
        narration:
            'After a long day, Momo the bear came home feeling tired. Grandma opened the door with a big smile, warm cookies, and a cozy blanket ready on the couch.',
        characterLine: 'It feels so nice to be home.',
        mood: 'loved',
        prompt: 'Momo feels loved. What should he do?',
        choices: [
          StoryChoice(
            text: 'Give Grandma a hug',
            response: 'Momo wrapped his arms around Grandma in a big, warm hug. "I love you," she said.',
            responseLine: 'I love you, Grandma!',
            nextChapter: 1,
          ),
          StoryChoice(
            text: 'Say "thank you"',
            response: 'Momo smiled and said, "Thank you for the cookies, Grandma." Her eyes sparkled.',
            responseLine: 'Thank you for caring about me!',
            nextChapter: 1,
          ),
        ],
      ),
      StoryChapter(
        title: 'Chapter 2: The Friendship Mission',
        narration:
            'Momo noticed his neighbor, a little puppy, sitting alone on the porch looking lonely. Momo felt so loved at home and wanted to share that feeling.',
        characterLine: 'Maybe I can make someone else feel loved too.',
        mood: 'loved',
        mission: FriendshipMission(
          title: 'Friendship Mission: Share the Love',
          description: 'The puppy next door looks lonely. How can Momo help?',
          options: ['Invite the puppy to share cookies', 'Wave but do nothing', 'Make a kind card for the puppy'],
          helpfulIndex: 0,
          successResponse:
              "Momo brought the puppy a cookie and invited him in. The puppy's tail wagged with joy. Sharing love made Momo's heart feel even bigger.",
          successLine: 'Sharing love feels wonderful!',
        ),
        choices: [
          StoryChoice(text: 'Continue', response: '', responseLine: '', nextChapter: 2),
        ],
      ),
      StoryChapter(
        title: 'Chapter 3: A Heart Full of Love',
        narration:
            "The puppy wagged his tail and smiled. Grandma brought another blanket and everyone sat together. Momo's home felt extra warm and full of love.",
        characterLine: 'Love grows when we share it!',
        mood: 'happy',
        prompt: 'How should Momo end the day?',
        choices: [
          StoryChoice(
            text: 'Read a story together',
            response: 'Momo, Grandma, and the puppy snuggled up and read a story together.',
            responseLine: 'This is the best feeling.',
            nextChapter: 3,
          ),
          StoryChoice(
            text: 'Sing a song together',
            response: 'They sang a sweet song together, and the room filled with warmth and laughter.',
            responseLine: 'I feel so loved!',
            nextChapter: 4,
          ),
        ],
      ),
      StoryChapter(
        title: 'Ending: The Storytime Hug',
        narration:
            "Momo fell asleep surrounded by love. He learned that love is something you can feel, give, and share. A small act of kindness can make someone's day brighter.",
        characterLine: 'I am loved, and I can share love too.',
        mood: 'loved',
        endingLabel: 'Warm Storytime Ending',
      ),
      StoryChapter(
        title: 'Ending: The Love Song',
        narration:
            'The sweet song filled the cozy home. Momo learned that love grows when it is shared with family and friends. His heart felt warm, safe, and very loved.',
        characterLine: 'Love makes every day special.',
        mood: 'loved',
        endingLabel: 'Love Song Ending',
      ),
    ],
  ),
];
