<!--
  One section per slide:   # <slide number> | <slide title>
  Under it:                ## Handout   (what participants see below the slide)
                           ## Script    (what you say; goes in the shaded speaker column)
  Use normal Markdown: **bold**, *italic*, lists, `inline code`, and fenced code blocks
  (```python ... ```). Do not use # headings inside a section; use **bold** lines instead.
  After you add, delete or reorder slides, run:  python build.py sync
-->

# 1 | Stable Diffusion

## Handout
Welcome to the talk, My name is Natalie Olivo out of Alicante, Spain. This is my first presentation with the AI Community here at Intellias, and I'm most looking forward to connecting with like-minded folks. This is a presentation about a fine-tuning technique for text to image applications.​

## Script

# 2 | How did we get here?

## Handout
I've been at Intellias for just over 6 months, and I've already had the chance to see a few presentations like this one. Here are some of my favorites. ​

When AI Agents Collaborate: From Single Agents to Self-Improving systems where the main takeaway is: ​Without governance, self improvement becomes drift.​

This was available to the public, and a very valuable PSA announcement for product designers​

Scala book lab by Olga Mazhara – still going on today. ​

This ambitious pursuit across a 635 text continues today, and is so important because building scalable agentic systems borrows from functional programming a lot. ​

Specifically, that both share properties of enabling local reasoning, and composition. ​

This weekly book club takes on example problems each week that take the title "Prompt Engineer" to the next level.​

At Intellias Learning week, we got to come together and learn about other peoples' client experiences with AI.​

We started the week by clarifying what enterprises really mean when they say they've adopted AI​

We covered which approaches to AI adoption work, by route of which approaches really call upon a consultant to redirect, or even, be the blame.​

I left encouraged, by how much potential is yet to be filled. And how we at Intellias are considering the whole design, the whole life cycle.​

The Linear Algebra of Prompts is what really inspired me though, because somewhere between the suite of skills that it takes to bring AI to life, we take time to review the math theory under the hood.​

​

This presentation is influenced by each of these. It goes deep into the theory, but in my own approach. I love understanding the building blocks so I can recompose them how I need. In this talk, I insist you come with me. I've taken some creative liberties in how I present the information, and you might not like them. But hopefully the discourse lets something new stick, and opens our eyes to become better problem solvers.​

## Script

# 3 | This presentation

## Handout

As a warning, I am not going to spend much time doing personalized setup advice. But I will be yapping about theory for a while, so you can tinker with it. ​

Quickstart tips:​

- Use a Google Drive (log in from your personal computer)​

- Use Google Colab​
   - Select the T4 Compute, this is GPU enabled. If this is your first time, it will fall within the free tier​
   - If not, you can opt into a pay-as-you-go plan, around 10 euros​

- Create a Huggingface Key - free​

- You can use my content to quickstart, but I'd rather you use your own! You can use anywhere between 8-20 photos.​

- If you do use your own content, don't change the name of the folder (nmo-sample) - I've prioritized showing you more stuff in this notebook over cleaning up the folder name reference, so you'd have the change it in a few places.​

​

If you make any improvements to the repo, thank you! Please fork. ​

## Script

# 4 | Speaker introduction (professional)

## Handout

I began my career as employee 50 at what would become a unicorn startup for supply chain intelligence mapping. I started as a Machine Learning Engineer, extracting industry relevant insights from the world's news corpus each day. Each NLP service I shipped needed to be owned by me, so I needed to be able to speak to how BERT performed compared to DistillBERT, and catch drift before anybody else did. So it became a platform. It was awesome, we caught food poisoning outbreaks at the source for proactive mitigation. But when competitor went public, it was time for me to shift gears.​​

Picking apart the different pieces of transformers for text was not so far off from how you do it with images. I got a role shipping an image classification solution on the edge. That means training a model, serving the inference on a tiny tiny computer (the edge device), and monitoring it with metrics, rather than real data from prod. Every bit of latency and size counted, so balancing the tradeoffs of different model compression methods was important. It was an interesting first taste of the computer vision field, I really earned my monitoring and CI/CD chops in this role, because of how the ownership of the final product was split up. ​​

This was all before 2023, in the US. I was wondering the same thing as many of us: Where was AI going and where do I belong in it? I'd interview but it's an admittedly tough market out there. I figured the best way to show was to show. I began taking on personal projects to figure out how AI could help my interests. ​

I reviewed what was exactly legal and possible for these all knowing LLMs to access. I compared what the old-school selenium scrapers could do compared to the LLM enabled ones. ​

For my court data scraper, https://nmolivo.github.io/cuyacourts/, it would have been 600x the cost in my estimate to use an LLM based solution.​

Then I looked into social media scraping, which involved creating a developer account, submitting a ToS and Privacy Policy document ahead of gaining access. I submitted to Meta my idea for a travel agent, and the tarot card reader you see in the demo.​

I decided like many AI practitioners, that community and culture was in my future so I moved to the volleyball capital of Spain and accepted a role here, helping a global retail client use AI to take ownership of their ocean-sized problems. (Pipeline logs)​

## Script
Now, why should you trust me to teach you about multi-modal building blocks? Because I've been building with them since 2017.​
# 5 | Table of Contents

## Handout
To me, it doesn't feel like a lot of these AI concepts are new, just a translation. It was through **Stable Diffusion** that I really got to connect and see how AI advances in text and images borrow techniques from one another and pushed eachother forward. The folks at Microsoft agreed. [@liu2021swin]


- We'll start with reviewing where Textual Inversion, a fine-tuning technique thrives. ​

- We'll then review different parts of Stable Diffusion were trianed. It's quite a Frankenstein method, tying together NLP, CNNs, Transformers, image, text – so it's ok if you're a little rusty. ​

- And even if you're not rusty, revisiting text and images side by side will offer a fresh perspective that strengthens your understanding.

- We'll review all the ways of fine-tuning, and what they look like, before taking a deep dive into Textual Inversion​

- And I'll go into some tips and tricks on my fine-tuning method of choice.

- Finally, I'll share some results.​

## Script

# 6 | Textual Inversion: the use cases

## Handout
You've heard the critics: "AI art is not real art", "AI art is stealth"​. Not really helpful in addressing our gripes with the accountability model, but let's consider.

At large: an individual's contribution to any given model's broader representation is infinitismally small.​

But say we could tokenize (in the NFT sense) the tokens (in the text sense).​

The supporting payment architecture and system would result in pennies to the artist ​– which doesn't mean we shouldn't try to build that!​

It's not hard to imagine how it'd be too much different from today: "credit" goes to the individuals with the platform to claim it. ​

You need fan loyalty, patents, lawyers, a team of vigilence, ie: Taylor Swift​

​

The thing about artists, is their fan affinities and their impact take all forms. And marketing budgets are just as mysterious.​


In tech, we've seen this technique: if it's not art, change what it's called then.​

When a tweet becomes a thread​, When a friend becomes a follower​, When a timeline becomes a feed

A new term, but the grounded user experience with it remains the same. ​
​

Not far off from what you can accomplish with Textual Inversion. It starts with the existing global representation, then uses a selected sample of photos to create a new token. That token can then be used in text prompts.​
 ​

It's a type of model customization, and the file responsible for the customization can be tiny, live locally, and have a visible delete option.​

- Individuals want personalization without feeling a breach of trust. ​

- And more broadly, a product might want a simple negative prompt to make sure hands only have 5 fingers.​

## Script

# 7 | Why a tarot reader and not a therapist

## Handout
In textual inversion, we're loading up one token with images that 'define' it, and using that token in text prompts.​​

How do we convey the user's sovereignty in this process? ​

I suggest: assigning the role of tarot reader, fortune teller; something the user is inclined to be skeptical. ​

The feminine, occult archetype has long inspired critique, and engaged critical thinking.​​

What is a tarot reader? ​​

A person who uses a tarot deck, usually 78 cards, to give guidance, reflection, or predictions. The reader shuffles the deck, lays cards out in a pattern called a "spread," and interprets each card's meaning based on its symbolism, position in the spread, and the question being asked.​
​

And the whole thing is a great illustration of important AI concepts:​

The symbolism in the cards represents the cycle of life. They're universal, with bias, of course. ​

This is like our pretrained knowledge. Like how each token has a learned embedding that encodes what it means on its own before any context.​

The question being asked is the query, it conditions the interpretation.​

And the Position in the spread is the positional encoding, the same card means different things in different slots.​

​

Before now, the fortune teller has been the oracle or guide in this vulnerable self-reflective process designed to offer insight into our life's mysteries. But now, the power, and the data, remains in the hands of the beholder.​

​

This demo keeps all your images in the compute, which is spun up and down, with ephemeral memory. It stores your ~3KB custom embedding locally, and can read it when the inference step is initiated.​

## Script

# 8 | QKV visualization
## Handout
This slide should be interpreted as art and there may be disagreements. I present to you another way to imagine Queries, Keys, Values. ​I think of it as a blanket spread on a beach.

A human language corpus is captured with minimally 523 dimensions, but usually 768 dimensions, and possibly up to 1024.

So it's either imagine a language so simple, it's just 2 dimensions, or imagine 523 dimensions. So while this analogy breaks down at some point, it's worthwhile to look at your blanket next time you're at the beach. 

The blanket represents our entire language's combinations of keys and the depth is like the strength of connections between the words. Gravity can be thought of as the attention. 

So if you think of dropping a marble, or a query, each token in the query influences the coordinates which it is dropped. Remember, the fabric represents all keys and their connection to one another.

If you think of the temperature of the marble as protons revolving around it at closer or further away from its center... the wider the revolution, the greater pool of possible next values.

The attention heads might mean there are 12 blankets on the beach, or 12 layers to this blanket, to capture the meaningful patterns of the 2D language. The inference step combines them all to make the best one-shot response to the query. 

One symptom of very high dimensions is that asking the same question twice improves the answer. And this behavior is not entirely understood. Maybe it finds some sort of local minima the first time around. So, there is a point where model complexity necessitates prompt complexity. [@stanford2026cs329a, at 12:30]

Fine tuning has the opportunity to make a world of a difference. 

## Script

# 9 | Images, they're just like text

## Handout

Long live tokenization. The objective remains: put the input into embedding space, and let the attention heads convert them to QKV. 

What makes Stable Diffusion different is instead of applying the tokenization to the whole image, it uses a **Variational Autoencoder** to translate the image to latent space. More on that later.

Text:

- Pre-processing: 
   - Conforming to unicode, sometimes lowercasing, collapsing excess white space
   - Break into sentence-wise pieces, done with a regex
- Tokenization - chunk into vocabulary words. Unknown words get broken into small, known parts.
   - Add start-of-text, end-of-text, and padding tokens (which are ignored by an attention mask later) to each sentence chunk
   - Integer ID is mapped to each token
- Embedding lookup - the model, not the tokenizer, can then return a vector and positional information based on the token IDs

For images with CLIP:

- Pre-processing
   - Conform color mode (RGB, CMYK)
   - Make all images the same size, and square. Can be accomplished with resizing, padding, cropping
   - Make all pixel values in each channel between 0 and 1 by dividing by 255.
- Normalization: subtract per-channel mean and divide by per-channel standard deviation.
- Tokenization
   - Split image into a grid of fixed-size patches
   - Flatten each patch into a vector
- Apply learned linear projection (like the lookup step with text tokens) to convert it into an embedding


For images with Stable Diffusion (text-to-image):

- Continuous latents; a VAE compresses the image into the correct size tensor.
- Diffusion transformer then patchifies it into tokens
- The UNET can use this in Convolutional Networks

## Script

# 10 | Transformers, They're just like CNNs

## Handout
Transformers have 12 attention heads across 12 layers capturing important patterns in language that are imperceptible to humans. It's ok to be reminded of feature maps in CNNs, here's where they're similar, and different.

- Convolutional layers are characterized by applying learned filters (3x3 pixels), called kernels, to the input image. The output is called a feature map. 
- Each new layer combines prior feature maps and adjusts kernel values.
- Then, in the fully connected or pooled layer (task dependent) the feature map gets weighted depending on its significance to the final prediction. The CNN's weights are static at inference.
- At inference, the head applies an attention computation, computed fresh from each input. A final output is composed from all the attention heads.

Bottlenecks that kept earlier squence models from scaling:

- Parallelism – processed tokens one at a time; training time used to grow linearly with sequence length. Now it's a few big matrix multiplications​

- Direct long-range connections  - any token's connection to any other token is reference-able, not vanishing in gradients after many sequential steps​

- Splitting each token into 3 learned projections – flexibility without complexity. ​

In Stable Diffusion, convolutions handle local spacial structure, attention layers handle global layout and link to prompt.

- The VAE (encoder and decoder)
   - encodes an image to latent space; compresses
   - decodes the denoised latent to a full resolution image
  
- The UNET (denoiser) is a hybrid of Convolutional and Attention layers
   - Self-attention over the latent's spacial position
   - Cross-attention against the text embedding

- CLIP Embeddings (the latent space that text and images share)
   - Purely transformer

## Script

# 11 | How a CNN Learns

## Handout

What we gained in flexibility, we lost some things CNNs are born with: the assumption of locality. And specifically when it comes to images, self-attention costs grow quadratically with the number of patches, so high resolution is expensive.

Rather than the surface area representing KQV, the surface area here represents a loss surface where lower is better. The lowest point represents the optimal set of weights for the model's objective. 

CNNs can be trained on relatively small datasets. The volume of data required is driven by number and similarity of classes, model size, image variety, label quality.

CNNs:

- Simple, clean task: thousands - tens of thousands of images
- Multi-class classification: 1000-5000 per class
- Fine-grained or noisy tasks: hundreds of thousands - millions

Transformers:

- ImageNet classifier: 1.3 million images
- CLIP: 400 million image-text pairs
- Stable Diffusion: billions of image text pairs

Transfer learning 

- Classification tasks: few hundred - few thousand images
- Fine tuning with DreamBooth/LoRA: 5 - 30 images
- Textual inversion: as few as 3 - 5 images

Now, let's think about how to fix under or overfit when none of the parameters are comprehensible.

- Overfit: Low training loss, high validation loss 
  - Drop-out - randomly disable nodes 
  - Weight decay - to penalize large weights, make others pick up the slack
  - Early stopping - when loss stops improving
  - Smaller, simpler model
  - Batch normalization
- Underfit: both losses high and similar
  - Bigger model
  - Train for longer
  - Tune the learning rate (use an optimizer like Adam)
  - Lower weight decay, less dropout

## Script

# 12 | Loss functions

## Handout
Creating a loss surface is task dependent, you must be able to calculate the difference between a correct prediction and an incorrect one across a continuous and sloped plane. As a reminder, this plane is not typically 3 dimensions.


This slide is for reference, and completeness. Loss functions represent what you're optimizing to reach your objective. 

Cross entropy for example, is a measure that grows when the prediction is confidently wrong and shrinks when it is confidently correct. It's differentiable over all model parameters. Training against it creates greater separationg of the different classes' representations in latent space.

::: {.eq title="Cross Entropy"}
$$H(q, p) = -\sum_{i=1}^{C} q_i \log p_i$$

- $H(q,p)$: the cross entropy, i.e. the loss
- $q$: the true distribution (1 for the correct class, 0 elsewhere)
- $p$: the model's predicted probabilities
- $C$: the number of classes
:::

- The loss functions must match the nature of the prediction, discrete or continuous. For example, when each example can have several labels at once, binary cross-entropy calculates a probability for each label.

- Contrastive learning is used in CLIP, which is just like cross-entropy: it pulls matching image/text pairs together and pushes mismatched pairs apart. What makes it contrastive is: it's only using the non-matching pairs from the training batch it appears in.


## Script

# 13 | Text to Image latent space

## Handout
As if representing the data wasn't enough, you also need to make sure your scoring and loss functions represent what you're optimizing for. 

Scoring ranks the candidates
Loss judges the ranking

Now when you think of converging Text and Images to share a latent space, you start somewhere. The KQV representations from Transformers.

To adjust them appropriately, it took 400 million captioned images. And the brilliance of transformers is that there's dynamic semantics, meaning it should have some image representation for every text in its corpus even if it wasn't explicitly trained to recognize a "queen" - it should be relatively close to terms that visually represent it; "human", "woman", "royal", "castle", "cape". 

As part of its forward pass in back propegation, CLIP uses the scoring function, cosine similarity, to measure the similarity between the image and text embedding.

Once the full set of scores is obtained, back propegation can start. The loss function is cross entropy again, but it's specifically Contrastive Loss when the classes are other items in the batch instead of a fixed label set.

Fun facts about CLIP:

- Only encodes, never decodes
- 400 million image/caption pairs, [@radford2021clip]
- The earlier LAION line of datasets were audited and found to have troublesome pairs of malign stereotypes, racist and ethnic slurs, [@birhane2021multimodal]
- Predicts a bag-of-words encoding of the caption, not the exact caption - 4x efficiency gain in training
- Has a 77 token limit for the input, so likely 75 usable tokens. Silently truncates more.
- Has 768 dimensions

## Script

# 14 | Training loop steps

## Handout
What do we mean by Optimizer? Usually ADAM - Adaptive Moment Estimation. It gives an effective step size to every weight. 

- Slows down if weight is taking too big of steps
- Speeds up if weight is taking too slow of steps. 
- Makes sure not to climb up the other side of the loss divot.
- Layers on top of learning rate and schedules.
- Converges faster with less tuning 

### Q: How do you make sure all the ingredients match?
A: The pre-trained model includes all the components required to setup a complete diffusion pipeline. They are stored in the following folders:

- `text_encoder`: Stable Diffusion uses CLIP, but other diffusion models may use other encoders such as BERT.
- `tokenizer`. It must match the one used by the `text_encoder` model.
- `scheduler`: The scheduling algorithm used to progressively add noise to the image during training.
- `unet`: The model used to generate the latent representation of the input.
- `vae`: Autoencoder module that we'll use to decode latent representations into real images.

We can load the components by using the subfolder argument to `from_pretrained`.

```python
text_encoder = CLIPTextModel.from_pretrained(
    pretrained_model_name_or_path,
    subfolder="text_encoder")

tokenizer = CLIPTokenizer.from_pretrained(
    pretrained_model_name_or_path,
    subfolder="tokenizer",)

noise_scheduler = DDPMScheduler.from_config(
    pretrained_model_name_or_path,
    subfolder="scheduler")

vae = AutoencoderKL.from_pretrained(
    pretrained_model_name_or_path,
    subfolder="vae",
    torch_dtype=torch.float16)

unet = UNet2DConditionModel.from_pretrained(
    pretrained_model_name_or_path,
    subfolder="unet",
    torch_dtype=torch.float16)
```
Textual-inversion fine-tuning for Stable Diffusion using d🧨ffusers notebook [@huggingface2022textualinversion]

## Script

# 15 | Stable Diffusion UNet

## Handout
Special because it operates completely in latent space, and uses image downsampling on the left side, the encoder, and upsampling on the right side, the decoder. With cross-attention to inform the decoder of the more global features captured from the encoder side.

- At the larger dimensions, it captures local, fine-grained structures like texture, color transitions, noise patterns, small details
   - Carries the least semantic meaning
- At the mid dimensions, the skip connections cary the high-resolution encoder features to the decoder.
- At the smaller dimensions, it learns global structure, like overall composition, object layout, pose, scene type, and "what is where"
   - Text prompt has the strongest effect here.

### Initiate the Stable Diffusion Pipeline
```python
pipe = StableDiffusionPipeline.from_pretrained(
    pretrained_model_name_or_path,
    text_encoder=text_encoder.to(torch.float16),
    tokenizer=tokenizer, # with <nmo> token added
    scheduler=DPMSolverMultistepScheduler.from_pretrained(
        pretrained_model_name_or_path, subfolder="scheduler"),
    torch_dtype=torch.float16,
).to("cuda")
```
Textual-inversion fine-tuning for Stable Diffusion using d🧨ffusers notebook [@huggingface2022textualinversion]

## Script

# 16 | Stable Diffusion Inference

## Handout
Inference takes a matter of seconds

- It starts with pure random Gaussian noise and the UNET produces an output of predicted noise at each time step.
- Then the scheduler takes that output to remove a bit of the noise and the result feeds the next step. 
- Starting at the top of the U again, with a slightly cleaner latent, the UNET denoises again.
- Controlled with number of steps, 20-50 and steered with text prompt.

One thing that can be changed in and out is the noise scheduler.  

> The U-Net iteratively denoises the random latent image representations while being conditioned on the text embeddings. The output of the U-Net, being the noise residual, is used to compute a denoised latent image representation via a scheduler algorithm. Many different scheduler algorithms can be used for this computation, each having its pros and cons. For Stable Diffusion, we recommend using one of:

> - PNDM scheduler.
> - K-LMS scheduler.
> - Heun Discrete scheduler.
> - DPM Solver Multistep scheduler. This scheduler is able to achieve great quality in less steps. You can try with 25 instead of the default 50!

The Stable Diffusion Notebook: [@huggingface2022sdnotebook]
## Script

# 17 | Text to Image fine tuning

## Handout
After this slide, you should be able to see why I insisted we cover each ingredient of Stable Diffusion. This presentation covers the simplest fine-tuning, but since you now know about each ingredient, you can begin to see how each of them can be opened for customization.

- Even in Textual inversion, you can add a scalar increase to the embedding of your new token, so there's emphasis on it, more than anything else, each time it appears in the prompt.

```python
original = pipe.text_encoder.get_input_embeddings().weight[tok_id].detach().clone()
pipe.text_encoder.get_input_embeddings().weight.data[tok_id] = original * 1.3
```

- But something to balance with that is the CFG scale. This is the classifier free guideance scale with Stable Diffusion ranging from 1-30, and at lower levels, it ignores your prompt.

- Many of the training hyperparameters and inference parameters could use optimizing, and do not have completely independent effects. Specifically for image generation, validating the quality can be very manual and subjective.

- So you're left with fine tuning options that are a bit more heavy handed. In business decisions like these, there's a balance to strike between over-engineering and "playing it safe", and depending on your bias, they may be the same thing. 

Here's a question for the audience: If you had to choose, Do we...

A. adopt a more complex fine-tuning method? or 

B. build out an experimentation framework so that swift, organized experimentation can compare the full potential of the simplest fine-tuning method first?



## Script

# 18 | Fine Tuning: Textual Inversion

## Handout
### Settings for the new concept
```python
what_to_teach = "style" 
#We use angle brackets to differentiate a token from other words/tokens, to avoid collision.
placeholder_token = "<nmo>" 
# a word that can summarise what your new concept is, to be used as a starting point
initializer_token = "muse"
```

### Add placeholder token in tokenizer
```python
num_added_tokens = tokenizer.add_tokens(placeholder_token)
```

### Get token ids for our placeholder and initializer token. 
```python
# Convert the initializer_token, placeholder_token to ids
token_ids = tokenizer.encode(initializer_token, add_special_tokens=False)
initializer_token_id = token_ids[0]
placeholder_token_id = tokenizer.convert_tokens_to_ids(placeholder_token)
```
We have added the `placeholder_token` in the tokenizer so we resize the token embeddings here, this will a include new embedding vector in the token embeddings for our `placeholder_token`
```python
text_encoder.resize_token_embeddings(len(tokenizer))
```

### Initialise the newly added placeholder token with the embeddings of the initializer token
```python
token_embeds = text_encoder.get_input_embeddings().weight.data
token_embeds[placeholder_token_id] = token_embeds[initializer_token_id]
```
### Freeze the rest
```python
def freeze_params(params):
    for param in params:
        param.requires_grad = False

# Freeze vae and unet
freeze_params(vae.parameters())
freeze_params(unet.parameters())
# Freeze all parameters except for the token embeddings in text encoder
params_to_freeze = itertools.chain(
    text_encoder.encoder.parameters(),
    text_encoder.final_layer_norm.parameters(),
    text_encoder.embeddings.position_embedding.parameters(),
)
freeze_params(params_to_freeze)
```

## Script

# 19 | Fine Tuning: Textual Inversion

## Handout


## Script

# 20 | Textual Inversion training hyperparameters

## Handout
There are different sizes of Stable Diffusion models, and each will need different training hyperparameters and inference parameters to reach comparable results. 


### Define training hyperparameters
```python
# @title 🌟 Set training hyperparameters
# Define hyperparameters for our training

hyperparameters = {
    "learning_rate": 2e-4,
    "scale_lr": True,
    "max_train_steps": 1500,
    "save_steps": 250,
    "train_batch_size": 4,
    "gradient_accumulation_steps": 1,
    "gradient_checkpointing": True,
    "mixed_precision": "fp16",
    "seed": 42,
    "output_dir": model_save_path,
    "weight_decay": 0
}
```

## Script

# 21 | Customization

## Handout
### Run the Stable Diffusion Pipeline - Inference
```python
# Don't forget to use the placeholder token <nmo> in your prompt.
# CLIP has a 77 token prompt limit.
prompt = "an <nmo> style tarot image a young farmer leaning on a hoe, studying a green bush with seven pentacles in it"
num_samples = 3 
num_rows = 1 
```
- Classifier-free guidance controls how strongly the model follows your text prompt during generation.
   - Low values (1-3) looser, more varied and creative, but the image may ignore parts of the prompt
   - Typical values (7-8) for SD 1.5/2.1: a good balance of prompt adherence and image quality.
   - High values (12+): follows the prompt very literally, but images tend to get oversaturated, overcontrasted and artifacty.
   - A value of 1 or less: best for SD-Turbo; the guidance term does nothing, so the pipeline skips the unconditioned pass entirely. That makes generation about twice as fast.

```python
cfg = 3 
inference_steps = 13 

all_images = []
for _ in range(num_rows):
    images = pipe([prompt] * num_samples, negative_prompt=[NEGATIVE_PROMPT] * num_samples, num_inference_steps=inference_steps, guidance_scale=cfg).images
    all_images.extend(images)

grid = image_grid(all_images, num_rows, num_samples)
grid
```

## Script

# 22 | Thank you

## Handout


## Script


