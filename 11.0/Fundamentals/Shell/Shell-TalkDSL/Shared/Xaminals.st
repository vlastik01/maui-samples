"Xaminals Shell hub. MAUI AppShell flyout, Domestic top tabs, bottom tabs, search, and detail routes."
SmalltalkMVUApp subclass: #XaminalsApp
    instanceVariableNames: ''
    classVariableNames: ''.

XaminalsApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isFlyoutOpen -> false.
        #section -> 'cats'.
        #searchQuery -> ''.
        #selected -> nil.
        #stack -> #( ).
        #navTransition -> #none.
        #cats -> #(
        #{ #name -> 'Abyssinian'. #location -> 'Ethiopia'. #details -> 'The Abyssinian is a breed of domestic short-haired cat with a distinctive tickedtabby coat, in which individual hairs are banded with different colors. The breed is named for Abyssinia (now called Ethiopia), where it is believed to have originated.'. #imageUrl -> 'cat.png' }
        #{ #name -> 'Arabian Mau'. #location -> 'Arabian Peninsula'. #details -> 'The Arabian Mau is a formal breed of domestic cat, originated from the desert cat, a short-haired landrace native to the desert of the Arabian Peninsula. It lives there in the streets and has adapted very well to the extreme climate. The Arabian Mau is recognized as a formal breed by few fancier and breeder organization and cat registry, World Cat Federation (WCF) and Emirates Feline Federation (EFF). Based on one landrace, the Arabian Mau is a natural breed.'. #imageUrl -> 'cat_face.png' }
        #{ #name -> 'Bengal'. #location -> 'Asia'. #details -> 'The Bengal cat is a domesticated cat breed created from hybrids of domestic cats and the Asian leopard cat – the breed name comes from the taxonomic name. Back-crossing to domestic cats is then done with the goal of creating a healthy, and docile cat with wild-looking, high-contrast coat. Bengals have a wild appearance and may show spots, rosettes, arrowhead markings, or marbling.'. #imageUrl -> 'cat.png' }
        #{ #name -> 'Burmese'. #location -> 'Thailand'. #details -> 'The Burmese cat is a breed of domestic cat, originating in Thailand, believed to have its roots near the present Thai-Burma border and developed in the United States and Britain.'. #imageUrl -> 'black_cat.png' }
        #{ #name -> 'Cyprus'. #location -> 'Cyprus'. #details -> 'Cyprus cats, also known as Cypriot cats, Saint Helen cats, and Saint Nicholas cats, are a landrace of domestic cat found across the island of Cyprus. A standardized breed is being developed from them; among cat fancier and breeder organizations, it is presently fully recognized by the World Cat Federation (WCF), with breeding regulated by the World Cat Congress (WCC), under the name Aphrodite''s Giant; and provisionally by The International Cat Association (TICA) as the Aphrodite. All three organizations permit shorthaired and semi-longhaired versions and no out-crossing to other breeds.'. #imageUrl -> 'cat.png' }
        #{ #name -> 'German Rex'. #location -> 'Germany'. #details -> 'The German Rex is a medium-sized breed with slender legs of a medium length. The head is round with well-developed cheeks and large, open ears. The eyes are of medium size in colours related to the coat colour. The coat is silky and short with a tendency to curl. The whiskers also curl, though less strongly than in the Cornish Rex. They may be nearly straight. All colours of coat, including white, are allowed. The body development is heavier than in the Cornish Rex - more like the European Shorthairs.'. #imageUrl -> 'cat_face.png' }
        #{ #name -> 'Highlander'. #location -> 'United States'. #details -> 'The Highlander (also known as the Highlander Shorthair, and originally as the Highland Lynx), is an experimental breed of cat. The unique appearance of the Highlander comes from the deliberate cross between the Desert Lynx and the Jungle Curl breeds, also recently developed. The latter of these has some non-domestic ancestry from two Asian small cat species, the leopard cat and jungle cat, making the Highlander nominally a feline hybrid, though its foundation stock is mostly domestic cat.'. #imageUrl -> 'cat.png' }
        #{ #name -> 'Manx'. #location -> 'Isle of Man'. #details -> 'The Manx cat is a breed of domestic cat originating on the Isle of Man, with a naturally occurring mutation that shortens the tail. Many Manx have a small stub of a tail, but Manx cats are best known as being entirely tailless; this is the most distinguishing characteristic of the breed, along with elongated hind legs and a rounded head. Manx cats come in all coat colours and patterns, though all-white specimens are rare, and the coat range of the original stock was more limited. Long-haired variants are sometimes considered a separate breed, the Cymric. Manx are prized as skilled hunters, and thus have often been sought by farmers with rodent problems, and been a preferred ship''s cat breed. They are said to be social, tame and active. An old local term for the cats on their home island is stubbin. Manx have been exhibited in cat shows since the 1800s, with the first known breed standard published in 1903.'. #imageUrl -> 'cat_face.png' }
        #{ #name -> 'Peterbald'. #location -> 'Russia'. #details -> 'The Peterbald is a cat breed of Russian origin. It was created in St Petersburg in 1994 from an experimental breeding by Olga S. Mironova. They resemble Oriental Shorthairs with a hair-losing gene. The breed was accepted for Championship class competition in 2009.'. #imageUrl -> 'cat.png' }
        #{ #name -> 'Scottish Fold'. #location -> 'Scotland'. #details -> 'The Scottish Fold is a breed of domestic cat with a natural dominant-gene mutation that affects cartilage throughout the body, causing the ears to fold, bending forward and down towards the front of the head, which gives the cat what is often described as an owl-like appearance.'. #imageUrl -> 'cat_face.png' }
        #{ #name -> 'Sphynx'. #location -> 'Europe'. #details -> 'The Sphynx cat is a breed of cat known for its lack of coat (fur). It was developed through selective breeding, starting in the 1960s. The skin should have the texture of chamois, as it has fine hairs, or they may be completely hairless. Whiskers may be present, either whole or broken, or may be totally absent. They also have a narrow, long head, and webbed feet. Their skin is the color that their fur would be, and all the usual cat markings (solid, point, van, tabby, tortie, etc.) may be found on the Sphynx cat''s skin. Because they have no coat, they lose more body heat than coated cats. This makes them warm to the touch as well as heat-seeking.'. #imageUrl -> 'cat.png' }
    ).
        #dogs -> #(
        #{ #name -> 'Afghan Hound'. #location -> 'Afghanistan'. #details -> 'The Afghan Hound is a hound that is distinguished by its thick, fine, silky coat and its tail with a ring curl at the end. The breed is selectively bred for its unique features in the cold mountains of Afghanistan.  Other names for this breed are Kuchi Hound, Tāzī, Balkh Hound, Baluchi Hound, Barakzai Hound, Shalgar Hound, Kabul Hound, Galanday Hound or sometimes incorrectly African Hound.'. #imageUrl -> 'dog.png' }
        #{ #name -> 'Alpine Dachsbracke'. #location -> 'Austria'. #details -> 'The Alpine Dachsbracke is a small breed of dog of the scent hound type originating in Austria. The Alpine Dachsbracke was bred to track wounded deer as well as boar, hare, and fox. It is highly efficient at following a trail even after it has gone cold. The Alpine Dachsbracke is very sturdy, and Austria is said to be the country of origin.'. #imageUrl -> 'dog_face.png' }
        #{ #name -> 'American Bulldog'. #location -> 'United States'. #details -> 'The American Bulldog is a breed of utility dog descended from the Old English Bulldog.'. #imageUrl -> 'dog.png' }
        #{ #name -> 'Bearded Collie'. #location -> 'Scotland'. #details -> 'The Bearded Collie, or Beardie, is a herding breed of dog once used primarily by Scottish shepherds, but now mostly a popular family companion. Bearded Collies have an average weight of 18–27 kilograms (40–60 lb). Males are around 51–56 centimetres (20–22 in) tall at the withers while females are around 51–53 centimetres (20–21 in) tall.'. #imageUrl -> 'dog_face.png' }
        #{ #name -> 'Boston Terrier'. #location -> 'United States'. #details -> 'The Boston Terrier is a breed of dog originating in the United States of America. This American Gentleman was accepted in 1893 by the American Kennel Club as a non-sporting breed. Color and markings are important when distinguishing this breed to the AKC standard. They should be either black, brindle or seal with white markings. Bostons are small and compact with a short tail and erect ears. The AKC says they are highly intelligent and very easily trained. They are friendly and can be stubborn at times. The average life span of a Boston is around 11 to 13 years, though some can live well into their teens.'. #imageUrl -> 'dog.png' }
        #{ #name -> 'Canadian Eskimo'. #location -> 'Canada'. #details -> 'The Canadian Eskimo Dog is an Arctic breed of working dog, which is often considered to be one of North America''s oldest and rarest remaining purebred indigenous domestic canines. Other names include qimmiq or qimmit. They were brought from Siberia to North America by the Thule people 1,000 years ago, along with the Greenland Dog that is genetically identical.'. #imageUrl -> 'guide_dog.png' }
        #{ #name -> 'Eurohound'. #location -> 'Scandinavia'. #details -> 'A Eurohound (also known as a Eurodog or Scandinavian hound) is a type of dog bred for sled dog racing. The Eurohound is typically crossbred from the Alaskan husky group and any of a number of pointing breeds.'. #imageUrl -> 'dog.png' }
        #{ #name -> 'Irish Terrier'. #location -> 'Ireland'. #details -> 'The Irish Terrier is a dog breed from Ireland, one of many breeds of terrier. The Irish Terrier is considered one of the oldest terrier breeds. The Dublin dog show in 1873 was the first to provide a separate class for Irish Terriers. By the 1880s, Irish Terriers were the fourth most popular breed in Ireland and Britain.'. #imageUrl -> 'dog_face.png' }
        #{ #name -> 'Kerry Beagle'. #location -> 'Ireland'. #details -> 'The Kerry Beagle is one of the oldest Irish hound breeds, believed to be descendant from the Old Southern Hound or the Celtic Hounds. It is the only extant scent hound breed native to Ireland.'. #imageUrl -> 'dog.png' }
        #{ #name -> 'Norwegian Buhund'. #location -> 'Norway'. #details -> 'The Norwegian Buhund is a breed of dog of the spitz type. It is closely related to the Icelandic Sheepdog and the Jämthund. The Buhund is used as an all purpose farm and herding dog, as well as watch dog and a nanny dog.'. #imageUrl -> 'dog_face.png' }
        #{ #name -> 'Patterdale Terrier'. #location -> 'England'. #details -> 'The Patterdale Terrier is a breed of dog descended from the Northern terrier breeds of the early 20th century. The origins of the breed can be traced back to the Lake District, specifically to Ullswater Hunt master Joe Bowman, an early Border Terrier breeder.'. #imageUrl -> 'dog.png' }
        #{ #name -> 'St. Bernard'. #location -> 'Italy, Switzerland'. #details -> 'The St. Bernard or St Bernard is a breed of very large working dog from the western Alps in Italy and Switzerland. They were originally bred for rescue by the hospice of the Great St Bernard Pass on the Italian-Swiss border. The hospice, built by and named after Italian monk Bernard of Menthon, acquired its first dogs between 1660 and 1670. The breed has become famous through tales of alpine rescues, as well as for its enormous size.'. #imageUrl -> 'service_dog.png' }
    ).
        #monkeys -> #(
        #{ #name -> 'Baboon'. #location -> 'Africa & Asia'. #details -> 'Baboons are African and Arabian Old World monkeys belonging to the genus Papio, part of the subfamily Cercopithecinae.'. #imageUrl -> 'monkey_face.png' }
        #{ #name -> 'Capuchin Monkey'. #location -> 'Central & South America'. #details -> 'The capuchin monkeys are New World monkeys of the subfamily Cebinae. Prior to 2011, the subfamily contained only a single genus, Cebus.'. #imageUrl -> 'monkey.png' }
        #{ #name -> 'Blue Monkey'. #location -> 'Central and East Africa'. #details -> 'The blue monkey or diademed monkey is a species of Old World monkey native to Central and East Africa, ranging from the upper Congo River basin east to the East African Rift and south to northern Angola and Zambia'. #imageUrl -> 'see_no_evil_monkey.png' }
        #{ #name -> 'Squirrel Monkey'. #location -> 'Central & South America'. #details -> 'The squirrel monkeys are the New World monkeys of the genus Saimiri. They are the only genus in the subfamily Saimirinae. The name of the genus Saimiri is of Tupi origin, and was also used as an English name by early researchers.'. #imageUrl -> 'hear_no_evil_monkey.png' }
        #{ #name -> 'Golden Lion Tamarin'. #location -> 'Brazil'. #details -> 'The golden lion tamarin also known as the golden marmoset, is a small New World monkey of the family Callitrichidae.'. #imageUrl -> 'speak_no_evil_monkey.png' }
        #{ #name -> 'Howler Monkey'. #location -> 'South America'. #details -> 'Howler monkeys are among the largest of the New World monkeys. Fifteen species are currently recognised. Previously classified in the family Cebidae, they are now placed in the family Atelidae.'. #imageUrl -> 'monkey_face.png' }
        #{ #name -> 'Japanese Macaque'. #location -> 'Japan'. #details -> 'The Japanese macaque, is a terrestrial Old World monkey species native to Japan. They are also sometimes known as the snow monkey because they live in areas where snow covers the ground for months each'. #imageUrl -> 'monkey.png' }
        #{ #name -> 'Mandrill'. #location -> 'Southern Cameroon, Gabon, Equatorial Guinea, and Congo'. #details -> 'The mandrill is a primate of the Old World monkey family, closely related to the baboons and even more closely to the drill. It is found in southern Cameroon, Gabon, Equatorial Guinea, and Congo.'. #imageUrl -> 'see_no_evil_monkey.png' }
        #{ #name -> 'Proboscis Monkey'. #location -> 'Borneo'. #details -> 'The proboscis monkey or long-nosed monkey, known as the bekantan in Malay, is a reddish-brown arboreal Old World monkey that is endemic to the south-east Asian island of Borneo.'. #imageUrl -> 'hear_no_evil_monkey.png' }
        #{ #name -> 'Red-shanked Douc'. #location -> 'Vietnam, Laos'. #details -> 'The red-shanked douc is a species of Old World monkey, among the most colourful of all primates. This monkey is sometimes called the "costumed ape" for its extravagant appearance. From its knees to its ankles it sports maroon-red "stockings", and it appears to wear white forearm length gloves. Its attire is finished with black hands and feet. The golden face is framed by a white ruff, which is considerably fluffier in males. The eyelids are a soft powder blue. The tail is white with a triangle of white hair at the base. Males of all ages have a white spot on both sides of the corners of the rump patch, and red and white genitals.'. #imageUrl -> 'speak_no_evil_monkey.png' }
        #{ #name -> 'Gray-shanked Douc'. #location -> 'Vietnam'. #details -> 'The gray-shanked douc langur is a douc species native to the Vietnamese provinces of Quảng Nam, Quảng Ngãi, Bình Định, Kon Tum, and Gia Lai. The total population is estimated at 550 to 700 individuals. In 2016, Dr Benjamin Rawson, Country Director of Fauna & Flora International - Vietnam Programme, announced a discovery of an additional population of more than 500 individuals found in Central Vietnam, bringing the total population up to approximately 1000 individuals.'. #imageUrl -> 'monkey_face.png' }
        #{ #name -> 'Golden Snub-nosed Monkey'. #location -> 'China'. #details -> 'The golden snub-nosed monkey is an Old World monkey in the Colobinae subfamily. It is endemic to a small area in temperate, mountainous forests of central and Southwest China. They inhabit these mountainous forests of Southwestern China at elevations of 1,500-3,400 m above sea level. The Chinese name is Sichuan golden hair monkey. It is also widely referred to as the Sichuan snub-nosed monkey. Of the three species of snub-nosed monkeys in China, the golden snub-nosed monkey is the most widely distributed throughout China.'. #imageUrl -> 'monkey.png' }
        #{ #name -> 'Black Snub-nosed Monkey'. #location -> 'China'. #details -> 'The black snub-nosed monkey, also known as the Yunnan snub-nosed monkey, is an endangered species of primate in the family Cercopithecidae. It is endemic to China, where it is known to the locals as the Yunnan golden hair monkey and the black golden hair monkey. It is threatened by habitat loss. It was named after Bishop Félix Biet.'. #imageUrl -> 'see_no_evil_monkey.png' }
        #{ #name -> 'Tonkin Snub-nosed Monkey'. #location -> 'Vietnam'. #details -> 'The Tonkin snub-nosed monkey or Dollman''s snub-nosed monkey is a slender-bodied arboreal Old World monkey, endemic to northern Vietnam. It is a black and white monkey with a pink nose and lips and blue patches round the eyes. It is found at altitudes of 200 to 1,200 m (700 to 3,900 ft) on fragmentary patches of forest on craggy limestone areas. First described in 1912, the monkey was rediscovered in 1990 but is exceedingly rare. In 2008, fewer than 250 individuals were thought to exist, and the species was the subject of intense conservation effort. The main threats faced by these monkeys is habitat loss and hunting, and the International Union for Conservation of Nature has rated the species as "critically endangered".'. #imageUrl -> 'hear_no_evil_monkey.png' }
        #{ #name -> 'Thomas''s Langur'. #location -> 'Indonesia'. #details -> 'Thomas''s langur is a species of primate in the family Cercopithecidae. It is endemic to North Sumatra, Indonesia. Its natural habitat is subtropical or tropical dry forests. It is threatened by habitat loss. Its native names are reungkah in Acehnese and kedih in Alas.'. #imageUrl -> 'speak_no_evil_monkey.png' }
        #{ #name -> 'Purple-faced Langur'. #location -> 'Sri Lanka'. #details -> 'The purple-faced langur, also known as the purple-faced leaf monkey, is a species of Old World monkey that is endemic to Sri Lanka. The animal is a long-tailed arboreal species, identified by a mostly brown appearance, dark face (with paler lower face) and a very shy nature. The species was once highly prevalent, found in suburban Colombo and the "wet zone" villages (areas with high temperatures and high humidity throughout the year, whilst rain deluges occur during the monsoon seasons), but rapid urbanization has led to a significant decrease in the population level of the monkeys.'. #imageUrl -> 'monkey_face.png' }
        #{ #name -> 'Gelada'. #location -> 'Ethiopia'. #details -> 'The gelada, sometimes called the bleeding-heart monkey or the gelada baboon, is a species of Old World monkey found only in the Ethiopian Highlands, with large populations in the Semien Mountains. Theropithecus is derived from the Greek root words for "beast-ape." Like its close relatives the baboons, it is largely terrestrial, spending much of its time foraging in grasslands.'. #imageUrl -> 'monkey.png' }
    ).
        #elephants -> #(
        #{ #name -> 'African Bush Elephant'. #location -> 'Africa'. #details -> 'The African bush elephant, also known as the African savanna elephant, is the larger of the two species of African elephants, and the largest living terrestrial animal. These elephants were previously regarded as the same species, but the African forest elephant has been reclassified as L. cyclotis.'. #imageUrl -> 'elephant.png' }
        #{ #name -> 'African Forest Elephant'. #location -> 'Africa'. #details -> 'The African forest elephant is a forest-dwelling species of elephant found in the Congo Basin. It is the smallest of the three extant species of elephant, but still one of the largest living terrestrial animals. The African forest elephant and the African bush elephan  were considered to be one species until genetic studies indicated that they separated an estimated 2–7 million years ago. From an estimated population size of over 2 million prior to the colonization of Africa, the population in 2015 is estimated to be about 100,000 forest elephants, mostly living in the forests of Gabon. Due to a slower birth rate, the forest elephant takes longer to recover from poaching, which caused its population to fall by 65% from 2002 to 2014.'. #imageUrl -> 'elephant.png' }
        #{ #name -> 'Desert Elephant'. #location -> 'Africa'. #details -> 'Desert elephants, or desert-adapted elephants are not a distinct species of elephant but are African bush elephants that have made their homes in the Namib and Sahara deserts in Africa. It was believed at one time that they were a subspecies of the African bush elephant but this is no longer thought to be the case. Desert-dwelling elephants were once more widespread in Africa than they are now and are currently found only in Namibia and Mali. They tend to migrate from one waterhole to another following traditional routes which depend on the seasonal availability of food and water. They face pressure from poaching and from changes in land use by humans.'. #imageUrl -> 'elephant.png' }
        #{ #name -> 'Borneo Elephant'. #location -> 'Asia'. #details -> 'The Borneo elephant, also called the Borneo pygmy elephant, is a subspecies of Asian elephant that inhabits northeastern Borneo, in Indonesia and Malaysia. Its origin remains the subject of debate. A definitive subspecific classification as Elephas maximus borneensis awaits a detailed range-wide morphometric and genetic study. Since 1986, Elephas maximus has been listed as Endangered on the IUCN Red List as the population has declined by at least 50% over the last three generations, estimated to be 60–75 years. The species is pre-eminently threatened by habitat loss, degradation and fragmentation.'. #imageUrl -> 'elephant.png' }
        #{ #name -> 'Indian Elephant'. #location -> 'Asia'. #details -> 'The Indian elephant is one of three extant recognized subspecies of the Asian elephant and native to mainland Asia. Since 1986, the Asian elephant has been listed as Endangered on the IUCN Red List as the wild population has declined by at least 50% since the 1930s to 1940s, i.e. three elephant generations. The Asian elephant is threatened by habitat loss, degradation and fragmentation.'. #imageUrl -> 'elephant.png' }
        #{ #name -> 'Sri Lankan Elephant'. #location -> 'Asia'. #details -> 'The Sri Lankan elephant is one of three recognized subspecies of the Asian elephant, and native to Sri Lanka. Since 1986, Elephas maximus has been listed as endangered by IUCN as the population has declined by at least 50% over the last three generations, estimated to be 60–75 years. The species is primarily threatened by habitat loss, degradation and fragmentation.'. #imageUrl -> 'elephant.png' }
        #{ #name -> 'Sumatran Elephant'. #location -> 'Asia'. #details -> 'The Sumatran elephant is one of three recognized subspecies of the Asian elephant, and native to the Indonesia island of Sumatra. In 2011, the Sumatran elephant has been classified as critically endangered by IUCN as the population has declined by at least 80% over the last three generations, estimated to be about 75 years. The subspecies is pre-eminently threatened by habitat loss, degradation and fragmentation, and poaching; over 69% of potential elephant habitat has been lost within the last 25 years. Much of the remaining forest cover is in blocks smaller than 250 km2 (97 sq mi), which are too small to contain viable elephant populations.'. #imageUrl -> 'elephant.png' }
        #{ #name -> 'Pygmy Elephant'. #location -> 'Africa & Asia'. #details -> 'Pygmy elephants live in both Africa and Asia.The African pygmy elephant is currently considered to be a tiny morph of the African forest elephant. The Borneo elephant, a well-documented variety of elephant, is also calledmpygmy elephant. This elephant, inhabiting tropical rainforest in north Borneo (east Sabah and extreme north Kalimantan), was long thought to be identical to the Asian elephant and descended from a captive population. In 2003, DNA comparison revealed them to be probably a new subspecies.'. #imageUrl -> 'elephant.png' }
        #{ #name -> 'Mammoth'. #location -> 'Extinct'. #details -> 'A mammoth is any species of the extinct genus Mammuthus, one of the many genera that make up the order of trunked mammals called proboscideans. The various species of mammoth were commonly equipped with long, curved tusks and, in northern species, a covering of long hair. They lived from the Pliocene epoch (from around 5 million years ago) into the Holocene at about 4,000 years ago, and various species existed in Africa, Europe, Asia, and North America. They were members of the family Elephantidae, which also contains the two genera of modern elephants and their ancestors.'. #imageUrl -> 'mammoth.png' }
        #{ #name -> 'Mastodon'. #location -> 'Extinct'. #details -> 'Mastodons are any species of extinct proboscideans in the genus Mammut, distantly related to elephants, that inhabited North and Central America during the late Miocene or late Pliocene up to their extinction at the end of the Pleistocene 10,000 to 11,000 years ago. Mastodons lived in herds and were predominantly forest-dwelling animals that fed on a mixed diet obtained by browsing and grazing with a seasonal preference for browsing, similar to living elephants.'. #imageUrl -> 'mammoth.png' }
        #{ #name -> 'Dwarf Elephant'. #location -> 'Extinct'. #details -> 'Dwarf elephants are prehistoric members of the order Proboscidea which, through the process of allopatric speciation on islands, evolved much smaller body sizes (around 1.5-2.3 metres) in comparison with their immediate ancestors. Dwarf elephants are an example of insular dwarfism, the phenomenon whereby large terrestrial vertebrates (usually mammals) that colonize islands evolve dwarf forms, a phenomenon attributed to adaptation to resource-poor environments and selection for early maturation and reproduction. Some modern populations of Asian elephants have also undergone size reduction on islands to a lesser degree, resulting in populations of pygmy elephants.'. #imageUrl -> 'elephant.png' }
        #{ #name -> 'Pygmy Mammoth'. #location -> 'Extinct'. #details -> 'The pygmy mammoth or Channel Islands mammoth is an extinct species of dwarf elephant descended from the Columbian mammoth of mainland North America. This species became extinct during the Quaternary extinction event in which many megafauna species became extinct due to changing conditions to which the species could not adapt. A case of island or insular dwarfism, from a recent analysis in 2010 it was determined that M. exilis was on average, 1.72 m (5.6 ft) tall at the shoulders and 760 kg (1,680 lb) in weight, in stark contrast to its 4.3 m (14 ft) tall, 9,070 kg (20,000 lb) ancestor. Another estimate gives a shoulder height of 2.02 m (6.6 ft) and a weight of 1,350 kg (2,980 lb).'. #imageUrl -> 'mammoth.png' }
    ).
        #bears -> #(
        #{ #name -> 'American Black Bear'. #location -> 'North America'. #details -> 'The American black bear is a medium-sized bear native to North America. It is the continent''s smallest and most widely distributed bear species. American black bears are omnivores, with their diets varying greatly depending on season and location. They typically live in largely forested areas, but do leave forests in search of food. Sometimes they become attracted to human communities because of the immediate availability of food. The American black bear is the world''s most common bear species.'. #imageUrl -> 'bear.png' }
        #{ #name -> 'Asian Black Bear'. #location -> 'Asia'. #details -> 'The Asian black bear, also known as the moon bear and the white-chested bear, is a medium-sized bear species native to Asia and largely adapted to arboreal life. It lives in the Himalayas, in the northern parts of the Indian subcontinent, Korea, northeastern China, the Russian Far East, the Honshū and Shikoku islands of Japan, and Taiwan. It is classified as vulnerable by the International Union for Conservation of Nature (IUCN), mostly because of deforestation and hunting for its body parts.'. #imageUrl -> 'bear.png' }
        #{ #name -> 'Brown Bear'. #location -> 'Northern Eurasia & North America'. #details -> 'The brown bear is a bear that is found across much of northern Eurasia and North America. In North America the population of brown bears are often called grizzly bears. It is one of the largest living terrestrial members of the order Carnivora, rivaled in size only by its closest relative, the polar bear, which is much less variable in size and slightly larger on average. The brown bear''s principal range includes parts of Russia, Central Asia, China, Canada, the United States, Scandinavia and the Carpathian region, especially Romania, Anatolia and the Caucasus. The brown bear is recognized as a national and state animal in several European countries.'. #imageUrl -> 'bear.png' }
        #{ #name -> 'Giant Panda'. #location -> 'China'. #details -> 'The giant panda, also known as panda bear or simply panda, is a bear native to south central China. It is easily recognized by the large, distinctive black patches around its eyes, over the ears, and across its round body. The name giant panda is sometimes used to distinguish it from the unrelated red panda. Though it belongs to the order Carnivora, the giant panda''s diet is over 99% bamboo. Giant pandas in the wild will occasionally eat other grasses, wild tubers, or even meat in the form of birds, rodents, or carrion. In captivity, they may receive honey, eggs, fish, yams, shrub leaves, oranges, or bananas along with specially prepared food.'. #imageUrl -> 'panda.png' }
        #{ #name -> 'Grizzly-Polar Bear Hybrid'. #location -> 'Canadian Arctic'. #details -> 'A grizzly–polar bear hybrid is a rare ursid hybrid that has occurred both in captivity and in the wild. In 2006, the occurrence of this hybrid in nature was confirmed by testing the DNA of a unique-looking bear that had been shot near Sachs Harbour, Northwest Territories on Banks Island in the Canadian Arctic. The number of confirmed hybrids has since risen to eight, all of them descending from the same female polar bear.'. #imageUrl -> 'polar_bear.png' }
        #{ #name -> 'Sloth Bear'. #location -> 'Indian Subcontinent'. #details -> 'The sloth bear is an insectivorous bear species native to the Indian subcontinent. It is listed as Vulnerable on the IUCN Red List, mainly because of habitat loss and degradation. It has also been called labiated bear because of its long lower lip and palate used for sucking insects. Compared to brown and black bears, the sloth bear is lankier, has a long, shaggy fur and a mane around the face, and long, sickle-shaped claws. It evolved from the ancestral brown bear during the Pleistocene and through convergent evolution shares features found in insect-eating mammals.'. #imageUrl -> 'bear.png' }
        #{ #name -> 'Sun Bear'. #location -> 'Southeast Asia'. #details -> 'The sun bear is a bear species occurring in tropical forest habitats of Southeast Asia. It is listed as Vulnerable on the IUCN Red List. The global population is thought to have declined by more than 30% over the past three bear generations. Suitable habitat has been dramatically reduced due to the large-scale deforestation that has occurred throughout Southeast Asia over the past three decades. The sun bear is also known as the honey bear, which refers to its voracious appetite for honeycombs and honey.'. #imageUrl -> 'bear.png' }
        #{ #name -> 'Polar Bear'. #location -> 'Arctic Circle'. #details -> 'The polar bear is a hypercarnivorous bear whose native range lies largely within the Arctic Circle, encompassing the Arctic Ocean, its surrounding seas and surrounding land masses. It is a large bear, approximately the same size as the omnivorous Kodiak bear. A boar (adult male) weighs around 350–700 kg (772–1,543 lb), while a sow (adult female) is about half that size. Although it is the sister species of the brown bear, it has evolved to occupy a narrower ecological niche, with many body characteristics adapted for cold temperatures, for moving across snow, ice and open water, and for hunting seals, which make up most of its diet. Although most polar bears are born on land, they spend most of their time on the sea ice. Their scientific name means maritime bear and derives from this fact. Polar bears hunt their preferred food of seals from the edge of sea ice, often living off fat reserves when no sea ice is present. Because of their dependence on the sea ice, polar bears are classified as marine mammals.'. #imageUrl -> 'polar_bear.png' }
        #{ #name -> 'Spectacled Bear'. #location -> 'South America'. #details -> 'The spectacled bear, also known as the Andean bear or Andean short-faced bear and locally as jukumari (Aymara), ukumari (Quechua) or ukuku, is the last remaining short-faced bear. Its closest relatives are the extinct Florida spectacled bear, and the giant short-faced bears of the Middle to Late Pleistocene age. Spectacled bears are the only surviving species of bear native to South America, and the only surviving member of the subfamily Tremarctinae. The species is classified as Vulnerable by the IUCN because of habitat loss.'. #imageUrl -> 'bear.png' }
        #{ #name -> 'Cave Bear'. #location -> 'Extinct'. #details -> 'The cave bear was a species of bear that lived in Europe and Asia during the Pleistocene and became extinct about 24,000 years ago during the Last Glacial Maximum. Both the word cave and the scientific name spelaeus are used because fossils of this species were mostly found in caves. This reflects the views of experts that cave bears may have spent more time in caves than the brown bear, which uses caves only for hibernation.'. #imageUrl -> 'bear.png' }
        #{ #name -> 'Short-faced Bear'. #location -> 'Extinct'. #details -> 'The short-faced bears is an extinct bear genus that inhabited North America during the Pleistocene epoch from about 1.8 Mya until 11,000 years ago. It was the most common early North American bear and was most abundant in California. There are two recognized species: Arctodus pristinus and Arctodus simus, with the latter considered to be one of the largest known terrestrial mammalian carnivores that has ever existed. It has been hypothesized that their extinction coincides with the Younger Dryas period of global cooling commencing around 10,900 BC.'. #imageUrl -> 'bear.png' }
        #{ #name -> 'California Grizzly Bear'. #location -> 'Extinct'. #details -> 'The California grizzly bear is an extinct subspecies of the grizzly bear, the very large North American brown bear. Grizzly could have meant grizzled (that is, with golden and grey tips of the hair) or fear-inspiring. Nonetheless, after careful study, naturalist George Ord formally classified it in 1815 – not for its hair, but for its character – as Ursus horribilis (terrifying bear). Genetically, North American grizzlies are closely related; in size and coloring, the California grizzly bear was much like the grizzly bear of the southern coast of Alaska. In California, it was particularly admired for its beauty, size and strength. The grizzly became a symbol of the Bear Flag Republic, a moniker that was attached to the short-lived attempt by a group of American settlers to break away from Mexico in 1846. Later, this rebel flag became the basis for the state flag of California, and then California was known as the Bear State.'. #imageUrl -> 'bear.png' }
    )
    }
]

XaminalsApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType next item query stack |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #toggleFlyout -> [
            model at: #isFlyoutOpen putImmutable: (((model at: #isFlyoutOpen) == true) ifTrue: [ false ] ifFalse: [ true ])
        ].
        #closeFlyout -> [
            model at: #isFlyoutOpen putImmutable: false
        ].
        #selectFlyoutItem -> [
            next := model at: #section putImmutable: (self sectionForFlyout: (msg at: #value) asString).
            next := next at: #isFlyoutOpen putImmutable: false.
            next := next at: #searchQuery putImmutable: ''.
            next := next at: #selected putImmutable: nil.
            next at: #stack putImmutable: #( )
        ].
        #selectBottomTab -> [
            next := model at: #section putImmutable: (self sectionForBottom: (msg at: #value) asString model: model).
            next := next at: #searchQuery putImmutable: ''.
            next := next at: #selected putImmutable: nil.
            next at: #stack putImmutable: #( )
        ].
        #selectDomesticTab -> [
            next := model at: #section putImmutable: (((msg at: #value) asString) = 'Dogs' ifTrue: [ 'dogs' ] ifFalse: [ 'cats' ]).
            next := next at: #searchQuery putImmutable: ''.
            next := next at: #selected putImmutable: nil.
            next at: #stack putImmutable: #( )
        ].
        #setSearchQuery -> [
            model at: #searchQuery putImmutable: (((msg at: #value) == nil) ifTrue: [ '' ] ifFalse: [ (msg at: #value) asString ])
        ].
        #selectAnimal -> [
            item := msg at: #value.
            next := model at: #selected putImmutable: item.
            next := next at: #searchQuery putImmutable: ''.
            stack := next at: #stack.
            stack := (stack == nil) ifTrue: [ #( ) ] ifFalse: [ stack ].
            NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: (self detailKeyFor: model)))
        ].
        #back -> [
            stack := model at: #stack.
            stack := (stack == nil) ifTrue: [ #( ) ] ifFalse: [ stack ].
            next := model at: #selected putImmutable: nil.
            NavStackChrome withNav: #pop model: (next at: #stack putImmutable: ((stack size) = 0 ifTrue: [ #( ) ] ifFalse: [ stack removeAtImmutable: (stack size) ]))
        ].
        #openUrl -> [ model ].
        #_ -> [ model ]
    }
]

XaminalsApp >> sectionForFlyout: title [
    <protocol: 'helpers'>
    (title = 'Domestic') ifTrue: [ ^ 'cats' ].
    (title = 'Monkeys') ifTrue: [ ^ 'monkeys' ].
    (title = 'Elephants') ifTrue: [ ^ 'elephants' ].
    (title = 'Bears') ifTrue: [ ^ 'bears' ].
    (title = 'About') ifTrue: [ ^ 'about' ].
    ^ 'cats'
]

XaminalsApp >> sectionForBottom: title model: model [
    <protocol: 'helpers'>
    (title = 'Domestic') ifTrue: [
        (((model at: #section) asString) = 'dogs') ifTrue: [ ^ 'dogs' ].
        ^ 'cats'
    ].
    (title = 'Monkeys') ifTrue: [ ^ 'monkeys' ].
    (title = 'Elephants') ifTrue: [ ^ 'elephants' ].
    (title = 'Bears') ifTrue: [ ^ 'bears' ].
    ^ 'cats'
]

XaminalsApp >> titleFor: model [
    <protocol: 'helpers'>
    | section |
    ((self isDetail: model) == true) ifTrue: [
        (self sectionOf: model) = 'cats' ifTrue: [ ^ 'Cat Details' ].
        (self sectionOf: model) = 'dogs' ifTrue: [ ^ 'Dog Details' ].
        (self sectionOf: model) = 'monkeys' ifTrue: [ ^ 'Monkey Details' ].
        (self sectionOf: model) = 'elephants' ifTrue: [ ^ 'Elephant Details' ].
        ^ 'Bear Details'
    ].
    section := self sectionOf: model.
    (section = 'cats') ifTrue: [ ^ 'Cats' ].
    (section = 'dogs') ifTrue: [ ^ 'Dogs' ].
    (section = 'monkeys') ifTrue: [ ^ 'Monkeys' ].
    (section = 'elephants') ifTrue: [ ^ 'Elephants' ].
    (section = 'bears') ifTrue: [ ^ 'Bears' ].
    ^ 'About'
]

XaminalsApp >> sectionOf: model [
    <protocol: 'helpers'>
    ^ ((model at: #section) == nil) ifTrue: [ 'cats' ] ifFalse: [ (model at: #section) asString ]
]

XaminalsApp >> isDetail: model [
    <protocol: 'helpers'>
    | stack |
    stack := model at: #stack.
    ((stack == nil) ifTrue: [ 0 ] ifFalse: [ stack size ]) > 0 ifTrue: [ ^ true ].
    ^ (model at: #selected) ~= nil
]

XaminalsApp >> isDomestic: model [
    <protocol: 'helpers'>
    | section |
    section := self sectionOf: model.
    (section = 'cats') ifTrue: [ ^ true ].
    ^ section = 'dogs'
]

XaminalsApp >> showsBottomTabs: model [
    <protocol: 'helpers'>
    ^ ((self sectionOf: model) = 'about') not
]

XaminalsApp >> showsDomesticTabs: model [
    <protocol: 'helpers'>
    ((self isDetail: model) == true) ifTrue: [ ^ false ].
    ^ self isDomestic: model
]

XaminalsApp >> hidesSearch: model [
    <protocol: 'helpers'>
    ((self isDetail: model) == true) ifTrue: [ ^ true ].
    ^ (self sectionOf: model) = 'about'
]

XaminalsApp >> barColorFor: model [
    <protocol: 'helpers'>
    | section |
    section := self sectionOf: model.
    (section = 'monkeys') ifTrue: [ ^ '{AppThemeBinding Light=#2B7A4B, Dark=#1F6A42}' ].
    (section = 'elephants') ifTrue: [ ^ '{AppThemeBinding Light=#4E5F9E, Dark=#3F4F86}' ].
    (section = 'bears') ifTrue: [ ^ '{AppThemeBinding Light=#8A5A36, Dark=#6B4630}' ].
    (section = 'about') ifTrue: [ ^ '{AppThemeBinding Light=#512BD4, Dark=#3E1FA8}' ].
    ^ '{AppThemeBinding Light=#B53D20, Dark=#A23B22}'
]

XaminalsApp >> tabSelectedColorFor: model [
    <protocol: 'helpers'>
    | section |
    section := self sectionOf: model.
    (section = 'monkeys') ifTrue: [ ^ '{AppThemeBinding Light=#2B7A4B, Dark=#6FD49A}' ].
    (section = 'elephants') ifTrue: [ ^ '{AppThemeBinding Light=#4E5F9E, Dark=#A9B6EC}' ].
    (section = 'bears') ifTrue: [ ^ '{AppThemeBinding Light=#8A5A36, Dark=#D9A57E}' ].
    ^ '{AppThemeBinding Light=#B53D20, Dark=#FF9B7A}'
]

XaminalsApp >> searchPlaceholderFor: model [
    <protocol: 'helpers'>
    | section |
    section := self sectionOf: model.
    (section = 'dogs') ifTrue: [ ^ 'Search dogs' ].
    (section = 'monkeys') ifTrue: [ ^ 'Search monkeys' ].
    (section = 'elephants') ifTrue: [ ^ 'Search elephants' ].
    (section = 'bears') ifTrue: [ ^ 'Search bears' ].
    ^ 'Search cats'
]

XaminalsApp >> introFor: model [
    <protocol: 'helpers'>
    | section |
    section := self sectionOf: model.
    (section = 'dogs') ifTrue: [ ^ 'Loyal companions, from Afghan Hounds to St. Bernards.' ].
    (section = 'monkeys') ifTrue: [ ^ 'Primates from rainforests, mountains and mangroves.' ].
    (section = 'elephants') ifTrue: [ ^ 'Giants of Africa and Asia, plus a few extinct relatives.' ].
    (section = 'bears') ifTrue: [ ^ 'From the Arctic ice to tropical forests.' ].
    ^ 'Curious, independent and endlessly photogenic. Tap a breed to learn more.'
]

XaminalsApp >> animalsFor: model [
    <protocol: 'helpers'>
    | section |
    section := self sectionOf: model.
    (section = 'dogs') ifTrue: [ ^ model at: #dogs ].
    (section = 'monkeys') ifTrue: [ ^ model at: #monkeys ].
    (section = 'elephants') ifTrue: [ ^ model at: #elephants ].
    (section = 'bears') ifTrue: [ ^ model at: #bears ].
    ((model at: #cats) == nil) ifTrue: [ ^ #( ) ].
    ^ model at: #cats
]

XaminalsApp >> visibleAnimals: model [
    <protocol: 'helpers'>
    | query items |
    items := self animalsFor: model.
    query := ((model at: #searchQuery) == nil) ifTrue: [ '' ] ifFalse: [ (model at: #searchQuery) asString ].
    (query isEmpty) ifTrue: [ ^ items ].
    ^ items select: [ :animal | (((animal at: #name) asString) asLowercase) includesSubstring: (query asLowercase) ]
]

XaminalsApp >> detailKeyFor: model [
    <protocol: 'helpers'>
    | section |
    section := self sectionOf: model.
    (section = 'dogs') ifTrue: [ ^ #dogDetails ].
    (section = 'monkeys') ifTrue: [ ^ #monkeyDetails ].
    (section = 'elephants') ifTrue: [ ^ #elephantDetails ].
    (section = 'bears') ifTrue: [ ^ #bearDetails ].
    ^ #catDetails
]

XaminalsApp >> footerDate [
    <protocol: 'helpers'>
    | stamp |
    stamp := '' todayDateString.
    ^ ('' nowMonthName) , ' ' , (stamp copyFrom: 9 to: 10) , ', ' , (stamp copyFrom: 1 to: 4)
]

XaminalsApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Flyout new
        isOpen: ((model at: #isFlyoutOpen) == true);
        paneWidth: 320;
        onDismiss: [ dispatch value: #closeFlyout ];
        flyout: (Overlay new
            add: (Image new source: 'flyout_pattern.png'; aspect: #aspectFill; yourself);
            add: (self flyoutPane: model dispatch: dispatch);
            yourself);
        detail: (self detailHost: model dispatch: dispatch);
        yourself
]

XaminalsApp >> flyoutPane: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | section |
    section := self sectionOf: model.
    ^ DockPanel new
        backgroundColor: '{AppThemeBinding Light=#FBF7F2, Dark=#15120F}';
        fillHeight: true;
        spacing: 0;
        userAppTheme: #light;
        add: ((self flyoutFooter) dock: #bottom; yourself);
        add: (VerticalStack new
            spacing: 0;
            add: (self flyoutHeader);
            add: (self flyoutItem: 'Domestic' icon: 'house_with_garden.png' selected: (self isDomestic: model) dispatch: dispatch);
            add: (self flyoutItem: 'Monkeys' icon: 'monkey.png' selected: (section = 'monkeys') dispatch: dispatch);
            add: (self flyoutItem: 'Elephants' icon: 'elephant.png' selected: (section = 'elephants') dispatch: dispatch);
            add: (self flyoutItem: 'Bears' icon: 'bear.png' selected: (section = 'bears') dispatch: dispatch);
            add: (self flyoutItem: 'About' icon: 'information.png' selected: (section = 'about') dispatch: dispatch);
            add: (self flyoutHelp: dispatch);
            yourself);
        yourself
]

XaminalsApp >> flyoutHeader [
    <protocol: 'ui-views'>
    ^ Card new
        margin: '12,8,12,12';
        padding: '20,0,20,18';
        cornerRadius: 24;
        height: 180;
        borderThickness: 0;
        backgroundBrushStart: '{AppThemeBinding Light=#B53D20, Dark=#8E321C}';
        backgroundBrushEnd: '{AppThemeBinding Light=#B3541C, Dark=#8A4514}';
        add: (VerticalStack new
            spacing: 4;
            add: (HorizontalStack new
                spacing: 2;
                add: (Image new source: 'cat.png'; width: 40; height: 40; yourself);
                add: (Image new source: 'dog.png'; width: 40; height: 40; yourself);
                add: (Image new source: 'monkey.png'; width: 40; height: 40; yourself);
                add: (Image new source: 'elephant.png'; width: 40; height: 40; yourself);
                add: (Image new source: 'bear.png'; width: 40; height: 40; yourself);
                yourself);
            add: (Label new text: 'Xaminals'; fontSize: 32; fontFamily: 'NunitoExtraBold'; color: '#FFFFFF'; yourself);
            add: (Label new text: 'A .NET MAUI Shell sample'; fontFamily: 'NunitoSemiBold'; color: '#FFFFFF'; yourself);
            yourself);
        yourself
]

XaminalsApp >> flyoutItem: title icon: icon selected: selected dispatch: dispatch [
    <protocol: 'ui-views'>
    | bg |
    bg := selected ifTrue: [ '{AppThemeBinding Light=#F4ECE2, Dark=#2F2823}' ] ifFalse: [ 'transparent' ].
    ^ Card new
        height: 52;
        padding: '16,0';
        cornerRadius: 0;
        backgroundColor: bg;
        borderThickness: 0;
        onTap: [ dispatch value: #{ #type -> #selectFlyoutItem. #value -> title } ];
        add: (HorizontalStack new
            spacing: 14;
            verticalAlignment: #center;
            add: (Image new source: icon; width: 28; height: 28; yourself);
            add: (Label new
                text: title;
                fontSize: 16;
                fontFamily: 'NunitoSemiBold';
                color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}';
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself
]

XaminalsApp >> flyoutHelp: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
        height: 52;
        padding: '16,0';
        cornerRadius: 0;
        backgroundColor: 'transparent';
        borderThickness: 0;
        onTap: [ dispatch value: #{ #type -> #openUrl. #value -> 'https://learn.microsoft.com/dotnet/maui/fundamentals/shell/' } ];
        add: (HorizontalStack new
            spacing: 14;
            verticalAlignment: #center;
            add: (Image new source: 'red_question_mark.png'; width: 28; height: 28; yourself);
            add: (Label new
                text: 'Help';
                fontSize: 16;
                fontFamily: 'NunitoSemiBold';
                color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}';
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself
]

XaminalsApp >> flyoutFooter [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        padding: '20,12,20,28';
        spacing: 4;
        add: (Label new text: 'Xaminals'; fontFamily: 'NunitoExtraBold'; alignment: #center; yourself);
        add: (Label new
            text: (self footerDate);
            fontSize: 13;
            color: '{AppThemeBinding Light=#75685D, Dark=#B5A99E}';
            alignment: #center;
            yourself);
        yourself
]

XaminalsApp >> detailHost: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | body |
    body := DockPanel new
        backgroundColor: '{AppThemeBinding Light=#FBF7F2, Dark=#15120F}';
        userAppTheme: #light;
        fillHeight: true;
        spacing: 0;
        add: ((self shellChrome: model dispatch: dispatch) dock: #top; yourself);
        add: (self pageBody: model dispatch: dispatch);
        yourself.
    ((self showsBottomTabs: model) == true) ifTrue: [
        ^ Overlay new
            add: body;
            add: ((self bottomTabs: model dispatch: dispatch) alignment: #center; verticalAlignment: #end; margin: '0,0,0,18'; yourself);
            yourself
    ].
    ^ body
]

XaminalsApp >> shellChrome: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | bar |
    bar := VerticalStack new
        spacing: 0;
        backgroundColor: (self barColorFor: model);
        add: (self navRow: model dispatch: dispatch);
        yourself.
    ((self showsDomesticTabs: model) == true) ifTrue: [
        bar add: (self domesticTabs: model dispatch: dispatch)
    ].
    ^ bar
]

XaminalsApp >> navRow: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | leading |
    leading := ((self isDetail: model) == true)
        ifTrue: [ self backButton: model dispatch: dispatch ]
        ifFalse: [
            Card new
                width: 36;
                height: 36;
                cornerRadius: 18;
                padding: 0;
                borderThickness: 0;
                backgroundColor: '#FFFFFF';
                alignment: #center;
                verticalAlignment: #center;
                margin: '4,0,0,0';
                onTap: [ dispatch value: #toggleFlyout ];
                add: (Hamburger new
                    color: (self barColorFor: model);
                    alignment: #center;
                    verticalAlignment: #center;
                    onTap: [ dispatch value: #toggleFlyout ];
                    yourself);
                yourself
        ].
    | bar |
    bar := VerticalStack new
        spacing: 8;
        padding: '8,8,8,8';
        add: (DockPanel new
            spacing: 0;
            add: (leading dock: #left; yourself);
            add: (Label new
                text: (self titleFor: model);
                fontSize: 17;
                fontFamily: 'NunitoSemiBold';
                color: '#FFFFFF';
                alignment: #center;
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself.
    ((self hidesSearch: model) == true) ifFalse: [
        bar add: (self searchField: model dispatch: dispatch)
    ].
    ^ bar
]

XaminalsApp >> backButton: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ((self sectionOf: model) = 'monkeys') ifTrue: [
        ^ ImageButton new
            source: 'back.png';
            width: 24;
            height: 24;
            margin: '12,8,8,8';
            tintColor: '#FFFFFF';
            onTap: [ dispatch value: #back ];
            yourself
    ].
    ^ Label new
        text: '‹';
        fontSize: 28;
        color: '#FFFFFF';
        margin: '12,0,8,0';
        verticalAlignment: #center;
        onTap: [ dispatch value: #back ];
        yourself
]

XaminalsApp >> searchField: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ TextField new
        searchBar;
        text: (((model at: #searchQuery) == nil) ifTrue: [ '' ] ifFalse: [ (model at: #searchQuery) asString ]);
        placeholder: (self searchPlaceholderFor: model);
        placeholderColor: '{AppThemeBinding Light=#75685D, Dark=#B5A99E}';
        fontFamily: 'NunitoSemiBold';
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221D19}';
        cornerRadius: 18;
        height: 36;
        margin: '12,0,12,4';
        onChange: [ :text | dispatch value: #{ #type -> #setSearchQuery. #value -> text } ];
        yourself
]

XaminalsApp >> domesticTabs: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | section |
    section := self sectionOf: model.
    ^ HorizontalStack new
        spacing: 24;
        padding: '16,0,16,8';
        add: (self topTab: 'Cats' selected: (section = 'cats') dispatch: dispatch);
        add: (self topTab: 'Dogs' selected: (section = 'dogs') dispatch: dispatch);
        yourself
]

XaminalsApp >> topTab: title selected: selected dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Label new
        text: title;
        fontSize: 15;
        fontFamily: (selected ifTrue: [ 'NunitoExtraBold' ] ifFalse: [ 'NunitoSemiBold' ]);
        color: (selected ifTrue: [ '#FFFFFF' ] ifFalse: [ '#E6FFFFFF' ]);
        onTap: [ dispatch value: #{ #type -> #selectDomesticTab. #value -> title } ];
        yourself
]

XaminalsApp >> pageBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ((self isDetail: model) == true) ifTrue: [ ^ self animalDetail: model ].
    ((self sectionOf: model) = 'about') ifTrue: [ ^ self aboutPage: dispatch ].
    ^ self animalList: model dispatch: dispatch
]

XaminalsApp >> animalList: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | query suggestions |
    query := ((model at: #searchQuery) == nil) ifTrue: [ '' ] ifFalse: [ (model at: #searchQuery) asString ].
    suggestions := (query isEmpty) ifTrue: [ nil ] ifFalse: [ self searchSuggestions: model dispatch: dispatch ].
    ^ Overlay new
        add: (ScrollView new
            pageKey: (self sectionOf: model);
            backgroundColor: '{AppThemeBinding Light=#FBF7F2, Dark=#15120F}';
            add: (VerticalStack new
                spacing: 0;
                padding: '0,0,0,96';
                add: (Label new
                    text: (self introFor: model);
                    fontSize: 16;
                    fontFamily: 'NunitoRegular';
                    color: '{AppThemeBinding Light=#75685D, Dark=#B5A99E}';
                    margin: '20,20,20,8';
                    yourself);
                add: (self animalRows: (self animalsFor: model) dispatch: dispatch);
                yourself);
            yourself);
        add: ((suggestions == nil)
            ifTrue: [ Label new text: ''; height: 0; yourself ]
            ifFalse: [ suggestions ]);
        yourself
]

XaminalsApp >> animalRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self animalRow: item dispatch: dispatch)
    ]
]

XaminalsApp >> animalRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
        margin: '16,6';
        padding: 12;
        cornerRadius: 22;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221D19}';
        borderColor: '{AppThemeBinding Light=#ECE3D8, Dark=#3A322C}';
        borderThickness: 1;
        onTap: [ dispatch value: #{ #type -> #selectAnimal. #value -> item } ];
            add: (Grid new
            columns: 3;
            columnWidths: 'auto,*,auto';
            spacing: 14;
            add: (Card new
                padding: 0;
                width: 60;
                height: 60;
                cornerRadius: 18;
                borderThickness: 0;
                column: 0;
                backgroundColor: '{AppThemeBinding Light=#F4ECE2, Dark=#2F2823}';
                add: (Image new source: ((item at: #imageUrl) asString); width: 44; height: 44; alignment: #center; verticalAlignment: #center; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 2;
                column: 1;
                verticalAlignment: #center;
                add: (Label new text: ((item at: #name) asString); fontSize: 17; fontFamily: 'NunitoExtraBold'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                add: (Label new text: ((item at: #location) asString); fontSize: 14; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#75685D, Dark=#B5A99E}'; yourself);
                yourself);
            add: (Label new text: '›'; column: 2; fontSize: 28; color: '{AppThemeBinding Light=#75685D, Dark=#B5A99E}'; verticalAlignment: #center; yourself);
            yourself);
        yourself
]

XaminalsApp >> searchSuggestions: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | items |
    items := self visibleAnimals: model.
    ^ Card new
        margin: '8,4,8,0';
        padding: 0;
        cornerRadius: 16;
        alignment: #stretch;
        verticalAlignment: #start;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221D19}';
        borderColor: '{AppThemeBinding Light=#ECE3D8, Dark=#3A322C}';
        borderThickness: 1;
        add: (items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
            col add: (self searchRow: item dispatch: dispatch)
        ]);
        yourself
]

XaminalsApp >> searchRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
        padding: '12,8';
        cornerRadius: 0;
        borderThickness: 0;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221D19}';
        onTap: [ dispatch value: #{ #type -> #selectAnimal. #value -> item } ];
        add: (HorizontalStack new
            spacing: 12;
            add: (Card new
                padding: 0;
                width: 40;
                height: 40;
                cornerRadius: 12;
                borderThickness: 0;
                backgroundColor: '{AppThemeBinding Light=#F4ECE2, Dark=#2F2823}';
                add: (Image new source: ((item at: #imageUrl) asString); width: 28; height: 28; alignment: #center; verticalAlignment: #center; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 2;
                verticalAlignment: #center;
                add: (Label new text: ((item at: #name) asString); fontSize: 16; fontFamily: 'NunitoSemiBold'; yourself);
                add: (Label new text: ((item at: #location) asString); fontSize: 13; color: '{AppThemeBinding Light=#75685D, Dark=#B5A99E}'; yourself);
                yourself);
            yourself);
        yourself
]

XaminalsApp >> animalDetail: model [
    <protocol: 'ui-views'>
    | item |
    item := model at: #selected.
    (item == nil) ifTrue: [ ^ Label new text: ''; yourself ].
    ^ ScrollView new
        pageKey: #details;
        backgroundColor: '{AppThemeBinding Light=#FBF7F2, Dark=#15120F}';
        animationKey: #navPage;
        animate: (NavStackChrome navAnimFor: model);
        add: (VerticalStack new
            spacing: 14;
            padding: '20,20,20,110';
            add: (Card new
                padding: 0;
                height: 208;
                cornerRadius: 32;
                borderThickness: 0;
                backgroundColor: '{AppThemeBinding Light=#F4ECE2, Dark=#2F2823}';
                add: (Image new
                    source: ((item at: #imageUrl) asString);
                    width: 148;
                    height: 148;
                    alignment: #center;
                    verticalAlignment: #center;
                    yourself);
                yourself);
            add: (Label new
                text: ((item at: #name) asString);
                fontSize: 32;
                fontFamily: 'NunitoExtraBold';
                color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}';
                margin: '4,10,4,0';
                yourself);
            add: (Card new
                padding: '10,6,14,6';
                cornerRadius: 18;
                alignment: #start;
                margin: '4,0';
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221D19}';
                borderColor: '{AppThemeBinding Light=#ECE3D8, Dark=#3A322C}';
                borderThickness: 1;
                add: (HorizontalStack new
                    spacing: 8;
                    add: (Image new source: 'globe.png'; width: 20; height: 20; yourself);
                    add: (Label new text: ((item at: #location) asString); fontFamily: 'NunitoSemiBold'; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 22;
                margin: '0,6,0,0';
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221D19}';
                borderColor: '{AppThemeBinding Light=#ECE3D8, Dark=#3A322C}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 8;
                    add: (Label new
                        text: 'ABOUT';
                        fontSize: 13;
                        fontFamily: 'NunitoExtraBold';
                        characterSpacing: 1.5;
                        color: '{AppThemeBinding Light=#75685D, Dark=#B5A99E}';
                        yourself);
                    add: (Label new
                        text: ((item at: #details) asString);
                        fontSize: 16;
                        fontFamily: 'NunitoRegular';
                        color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

XaminalsApp >> aboutPage: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #about;
        backgroundColor: '{AppThemeBinding Light=#FBF7F2, Dark=#15120F}';
        add: (VerticalStack new
            spacing: 0;
            add: (Card new
                padding: '24,8,24,16';
                cornerRadius: 0;
                height: 200;
                borderThickness: 0;
                backgroundBrushStart: '{AppThemeBinding Light=#512BD4, Dark=#3E1FA8}';
                backgroundBrushEnd: '{AppThemeBinding Light=#8B6CF5, Dark=#5A3BC4}';
                add: (Image new source: 'dotnet_bot.png'; width: 168; height: 168; aspectFit; alignment: #center; verticalAlignment: #center; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 16;
                padding: '20,24,20,40';
                add: (HorizontalStack new
                    spacing: 0;
                    add: (Label new text: 'Xaminals'; fontSize: 32; fontFamily: 'NunitoExtraBold'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: '  1.0'; fontSize: 18; fontFamily: 'NunitoSemiBold'; color: '{AppThemeBinding Light=#75685D, Dark=#B5A99E}'; verticalAlignment: #end; yourself);
                    yourself);
                add: (WrapStack new
                    spacing: 0;
                    add: (Label new text: 'A '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'pocket '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'field '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'guide '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'to '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'animals, '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'written '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'in '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'XAML '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'and '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'C# '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new text: 'with '; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    add: (Label new
                        text: '.NET MAUI';
                        fontSize: 16;
                        fontFamily: 'NunitoExtraBold';
                        color: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}';
                        underline;
                        onTap: [ dispatch value: #{ #type -> #openUrl. #value -> 'https://learn.microsoft.com/dotnet/maui' } ];
                        yourself);
                    add: (Label new text: '.'; fontSize: 16; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                    yourself);
                add: (Card new
                    padding: 20;
                    cornerRadius: 22;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221D19}';
                    borderColor: '{AppThemeBinding Light=#ECE3D8, Dark=#3A322C}';
                    borderThickness: 1;
                    add: (Grid new
                        columns: 2;
                        rows: 6;
                        columnWidths: 'auto,*';
                        rowHeights: 'auto,auto,auto,auto,auto,auto';
                        spacing: 10;
                        add: (Label new
                            text: 'WHAT THIS SAMPLE SHOWS';
                            row: 0;
                            column: 0;
                            columnSpan: 2;
                            fontSize: 13;
                            fontFamily: 'NunitoExtraBold';
                            characterSpacing: 1.5;
                            color: '{AppThemeBinding Light=#75685D, Dark=#B5A99E}';
                            yourself);
                        add: (Ellipse new row: 1; column: 0; width: 8; height: 8; fill: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}'; verticalAlignment: #start; margin: '0,8,0,0'; yourself);
                        add: (Label new text: 'A flyout with a header, footer, items and a menu item'; row: 1; column: 1; fontSize: 15; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                        add: (Ellipse new row: 2; column: 0; width: 8; height: 8; fill: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}'; verticalAlignment: #start; margin: '0,8,0,0'; yourself);
                        add: (Label new text: 'Bottom tabs, plus top tabs in the Domestic section'; row: 2; column: 1; fontSize: 15; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                        add: (Ellipse new row: 3; column: 0; width: 8; height: 8; fill: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}'; verticalAlignment: #start; margin: '0,8,0,0'; yourself);
                        add: (Label new text: 'Route navigation that passes query parameters to detail pages'; row: 3; column: 1; fontSize: 15; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                        add: (Ellipse new row: 4; column: 0; width: 8; height: 8; fill: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}'; verticalAlignment: #start; margin: '0,8,0,0'; yourself);
                        add: (Label new text: 'A SearchHandler with templated suggestions on every list'; row: 4; column: 1; fontSize: 15; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                        add: (Ellipse new row: 5; column: 0; width: 8; height: 8; fill: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}'; verticalAlignment: #start; margin: '0,8,0,0'; yourself);
                        add: (Label new text: 'A custom back button on the monkey details page'; row: 5; column: 1; fontSize: 15; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                        yourself);
                    yourself);
                add: (Button new
                    text: 'Learn more about Shell';
                    padding: '20,14';
                    cornerRadius: 16;
                    minHeight: 48;
                    backgroundColor: '#512BD4';
                    fontSize: 16;
                    fontFamily: 'NunitoExtraBold';
                    foregroundColor: '#FFFFFF';
                    alignment: #stretch;
                    onTap: [ dispatch value: #{ #type -> #openUrl. #value -> 'https://learn.microsoft.com/dotnet/maui/fundamentals/shell/' } ];
                    yourself);
                yourself);
            yourself);
        yourself
]

XaminalsApp >> bottomTabs: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | section selected |
    section := self sectionOf: model.
    selected := (self isDomestic: model) ifTrue: [ 'Domestic' ] ifFalse: [
        (section = 'monkeys') ifTrue: [ 'Monkeys' ] ifFalse: [
            (section = 'elephants') ifTrue: [ 'Elephants' ] ifFalse: [ 'Bears' ]
        ]
    ].
    ^ Card new
        padding: '8,6';
        cornerRadius: 28;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1C1815}';
        borderColor: '{AppThemeBinding Light=#ECE3D8, Dark=#3A322C}';
        borderThickness: 1;
        add: (HorizontalStack new
            spacing: 4;
            add: (self bottomTab: 'Domestic' icon: 'icon_domestic.png' selected: (selected = 'Domestic') color: (self tabSelectedColorFor: model) dispatch: dispatch);
            add: (self bottomTab: 'Monkeys' icon: 'icon_monkey.png' selected: (selected = 'Monkeys') color: (self tabSelectedColorFor: model) dispatch: dispatch);
            add: (self bottomTab: 'Elephants' icon: 'icon_elephant.png' selected: (selected = 'Elephants') color: (self tabSelectedColorFor: model) dispatch: dispatch);
            add: (self bottomTab: 'Bears' icon: 'icon_bear.png' selected: (selected = 'Bears') color: (self tabSelectedColorFor: model) dispatch: dispatch);
            yourself);
        yourself
]

XaminalsApp >> bottomTab: title icon: icon selected: selected color: color dispatch: dispatch [
    <protocol: 'ui-views'>
    | fg bg |
    fg := selected ifTrue: [ color ] ifFalse: [ '{AppThemeBinding Light=#75685D, Dark=#8F8378}' ].
    bg := selected ifTrue: [ '{AppThemeBinding Light=#F4ECE2, Dark=#2F2823}' ] ifFalse: [ 'transparent' ].
    ^ Card new
        padding: '10,6';
        cornerRadius: 22;
        backgroundColor: bg;
        borderThickness: 0;
        onTap: [ dispatch value: #{ #type -> #selectBottomTab. #value -> title } ];
        add: (VerticalStack new
            spacing: 2;
            alignment: #center;
            add: (Image new source: icon; width: 22; height: 22; tintColor: fg; yourself);
            add: (Label new text: title; fontSize: 11; fontFamily: 'NunitoSemiBold'; color: fg; alignment: #center; yourself);
            yourself);
        yourself
]

"Migrated from MAUI AboutPage.xaml + AboutPageViewModel"
SmalltalkMVUApp subclass: #AboutPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

AboutPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

AboutPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #tap -> [
            model at: #status putImmutable: 'tap fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

AboutPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #about;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 8;
            add: (VerticalStack new
                spacing: 8;
                padding: '24,8,24,16';
                add: (Image new source: 'dotnet_bot.png'; aspectFit; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 16;
                padding: '20,24,20,40';
                add: (Label new text: 'Xaminals  1.0'; fontSize: 15; fontFamily: 'NunitoRegular'; color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}'; yourself);
                add: (Label new
                    text: 'A pocket field guide to animals, written in XAML and C# with .NET MAUI.';
                    row: 1;
                    column: 0;
                    fontSize: 16;
                    fontFamily: 'NunitoRegular';
                    color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}';
                    yourself);
                add: (Card new
                    padding: 20;
                    cornerRadius: 22;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221D19}';
                    row: 2;
                    column: 0;
                    borderColor: '{AppThemeBinding Light=#ECE3D8, Dark=#3A322C}';
                    borderThickness: 1;
                    add: (Grid new
                        columns: 2;
                        rows: 6;
                        columnWidths: 'auto,*';
                        rowHeights: 'auto,auto,auto,auto,auto,auto';
                        spacing: 10;
                        add: (Label new
                            text: 'WHAT THIS SAMPLE SHOWS';
                            row: 0;
                            column: 0;
                            columnSpan: 2;
                            fontSize: 13;
                            fontFamily: 'NunitoExtraBold';
                            characterSpacing: 1.5;
                            color: '{AppThemeBinding Light=#75685D, Dark=#B5A99E}';
                            yourself);
                        add: (Ellipse new width: 8; height: 8; fill: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}'; verticalAlignment: #start; margin: '0,8,0,0'; yourself);
                        add: (Label new
                            text: 'A flyout with a header, footer, items and a menu item';
                            row: 1;
                            column: 1;
                            fontSize: 15;
                            fontFamily: 'NunitoRegular';
                            color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}';
                            yourself);
                        add: (Ellipse new width: 8; height: 8; fill: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}'; verticalAlignment: #start; margin: '0,8,0,0'; yourself);
                        add: (Label new
                            text: 'Bottom tabs, plus top tabs in the Domestic section';
                            row: 2;
                            column: 1;
                            fontSize: 15;
                            fontFamily: 'NunitoRegular';
                            color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}';
                            yourself);
                        add: (Ellipse new width: 8; height: 8; fill: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}'; verticalAlignment: #start; margin: '0,8,0,0'; yourself);
                        add: (Label new
                            text: 'Route navigation that passes query parameters to detail pages';
                            row: 3;
                            column: 1;
                            fontSize: 15;
                            fontFamily: 'NunitoRegular';
                            color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}';
                            yourself);
                        add: (Ellipse new width: 8; height: 8; fill: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}'; verticalAlignment: #start; margin: '0,8,0,0'; yourself);
                        add: (Label new
                            text: 'A SearchHandler with templated suggestions on every list';
                            row: 4;
                            column: 1;
                            fontSize: 15;
                            fontFamily: 'NunitoRegular';
                            color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}';
                            yourself);
                        add: (Ellipse new width: 8; height: 8; fill: '{AppThemeBinding Light=#512BD4, Dark=#B9A6FF}'; verticalAlignment: #start; margin: '0,8,0,0'; yourself);
                        add: (Label new
                            text: 'A custom back button on the monkey details page';
                            row: 5;
                            column: 1;
                            fontSize: 15;
                            fontFamily: 'NunitoRegular';
                            color: '{AppThemeBinding Light=#2B2420, Dark=#F5EFE9}';
                            yourself);
                        yourself);
                    yourself);
                add: (Button new
                    text: 'Learn more about Shell';
                    padding: '20,14';
                    cornerRadius: 16;
                    minHeight: 48;
                    backgroundColor: '#512BD4';
                    row: 3;
                    column: 0;
                    fontSize: 16;
                    fontFamily: 'NunitoExtraBold';
                    foregroundColor: #white;
                    alignment: #stretch;
                    onTap: [ dispatch value: #{ #type -> #tap. #value -> 'https://learn.microsoft.com/dotnet/maui/fundamentals/shell/' } ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI BearDetailPage.xaml + BearDetailPageViewModel"
SmalltalkMVUApp subclass: #BearDetailPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BearDetailPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{ }
]

BearDetailPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #_ -> [ model ]
    }
]

BearDetailPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Label new
        pageKey: #bearDetail; text: '[Unsupported MAUI control: AnimalDetailView]'; fontSize: 13; color: #gray; yourself
]

"Migrated from MAUI BearsPage.xaml + BearsPageViewModel"
SmalltalkMVUApp subclass: #BearsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BearsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( )
    }
]

BearsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #collectionViewSelectionChanged -> [
    | next item |
    item := msg at: #value.
    next := model.
    next := next at: #name putImmutable: (item at: #name).
    next := next at: #location putImmutable: (item at: #location).
    next := next at: #imageUrl putImmutable: (item at: #imageUrl).
    | stack |
    stack := next at: #stack.
    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #monkeyDetails))
].
        #_ -> [ model ]
    }
]

BearsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ListView new
        pageKey: #bears; items: #( ); spacing: 8; yourself
]

"Migrated from MAUI CatDetailPage.xaml + CatDetailPageViewModel"
SmalltalkMVUApp subclass: #CatDetailPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CatDetailPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{ }
]

CatDetailPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #_ -> [ model ]
    }
]

CatDetailPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Label new
        pageKey: #catDetail; text: '[Unsupported MAUI control: AnimalDetailView]'; fontSize: 13; color: #gray; yourself
]

"Migrated from MAUI CatsPage.xaml + CatsPageViewModel"
SmalltalkMVUApp subclass: #CatsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CatsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( )
    }
]

CatsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #collectionViewSelectionChanged -> [
    | next item |
    item := msg at: #value.
    next := model.
    next := next at: #name putImmutable: (item at: #name).
    next := next at: #location putImmutable: (item at: #location).
    next := next at: #imageUrl putImmutable: (item at: #imageUrl).
    | stack |
    stack := next at: #stack.
    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #monkeyDetails))
].
        #_ -> [ model ]
    }
]

CatsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ListView new
        pageKey: #cats; items: #( ); spacing: 8; yourself
]

"Migrated from MAUI DogDetailPage.xaml + DogDetailPageViewModel"
SmalltalkMVUApp subclass: #DogDetailPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

DogDetailPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{ }
]

DogDetailPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #_ -> [ model ]
    }
]

DogDetailPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Label new
        pageKey: #dogDetail; text: '[Unsupported MAUI control: AnimalDetailView]'; fontSize: 13; color: #gray; yourself
]

"Migrated from MAUI DogsPage.xaml + DogsPageViewModel"
SmalltalkMVUApp subclass: #DogsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

DogsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( )
    }
]

DogsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #collectionViewSelectionChanged -> [
    | next item |
    item := msg at: #value.
    next := model.
    next := next at: #name putImmutable: (item at: #name).
    next := next at: #location putImmutable: (item at: #location).
    next := next at: #imageUrl putImmutable: (item at: #imageUrl).
    | stack |
    stack := next at: #stack.
    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #monkeyDetails))
].
        #_ -> [ model ]
    }
]

DogsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ListView new
        pageKey: #dogs; items: #( ); spacing: 8; yourself
]

"Migrated from MAUI ElephantDetailPage.xaml + ElephantDetailPageViewModel"
SmalltalkMVUApp subclass: #ElephantDetailPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ElephantDetailPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{ }
]

ElephantDetailPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #_ -> [ model ]
    }
]

ElephantDetailPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Label new
        pageKey: #elephantDetail; text: '[Unsupported MAUI control: AnimalDetailView]'; fontSize: 13; color: #gray; yourself
]

"Migrated from MAUI ElephantsPage.xaml + ElephantsPageViewModel"
SmalltalkMVUApp subclass: #ElephantsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ElephantsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( )
    }
]

ElephantsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #collectionViewSelectionChanged -> [
    | next item |
    item := msg at: #value.
    next := model.
    next := next at: #name putImmutable: (item at: #name).
    next := next at: #location putImmutable: (item at: #location).
    next := next at: #imageUrl putImmutable: (item at: #imageUrl).
    | stack |
    stack := next at: #stack.
    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #monkeyDetails))
].
        #_ -> [ model ]
    }
]

ElephantsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ListView new
        pageKey: #elephants; items: #( ); spacing: 8; yourself
]

"Migrated from MAUI MonkeyDetailPage.xaml + MonkeyDetailViewModel"
SmalltalkMVUApp subclass: #MonkeyDetailPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MonkeyDetailPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #monkey -> ''.
        #status -> ''
    }
]

MonkeyDetailPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #back -> [
            "TODO (MAUI line 1): await Shell.Current.GoToAsync('..');"
            model at: #status putImmutable: 'back fired'
        ].
        #_ -> [ model ]
    }
]

MonkeyDetailPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Label new
        pageKey: #monkeyDetail; text: '[Unsupported MAUI control: AnimalDetailView]'; fontSize: 13; color: #gray; yourself
]

"Migrated from MAUI MonkeysPage.xaml + MonkeysPageViewModel"
SmalltalkMVUApp subclass: #MonkeysPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MonkeysPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( )
    }
]

MonkeysPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #collectionViewSelectionChanged -> [
    | next item |
    item := msg at: #value.
    next := model.
    next := next at: #name putImmutable: (item at: #name).
    next := next at: #location putImmutable: (item at: #location).
    next := next at: #imageUrl putImmutable: (item at: #imageUrl).
    | stack |
    stack := next at: #stack.
    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #monkeyDetails))
].
        #_ -> [ model ]
    }
]

MonkeysPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ListView new
        pageKey: #monkeys; items: #( ); spacing: 8; yourself
]
