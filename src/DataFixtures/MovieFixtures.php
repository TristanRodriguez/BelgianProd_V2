<?php

namespace App\DataFixtures;

use App\DataFixtures\CategoryFixtures;
use App\Entity\Category;
use App\Entity\Movie;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Common\DataFixtures\DependentFixtureInterface;
use Doctrine\Persistence\ObjectManager;

class MovieFixtures extends Fixture implements DependentFixtureInterface
{

    public function getDependencies(): array
    {
        return [
            CategoryFixtures::class,
        ];
    }

    public function load(ObjectManager $manager): void
    {
        $data = [
            [
                "title" => "Avatar",
                "description" => "En 2154, Jake Sully, un ancien Marine paraplégique, remplace son frère jumeau décédé sur Pandora, une lune luxuriante du système d'Alpha du Centaure. Grâce au programme Avatar, il projette son esprit dans un corps hybride biologique de Na'vi pour infiltrer le peuple autochtone et faciliter l'exploitation d'un minerai précieux par la RDA. Au contact de Neytiri et des Na'vi, Jake se rallie à leur cause et mène la résistance contre les forces humaines.",
                "category" => "Fantastique"
            ],
            [
                "title" => "The score",
                "description" => "The Score (2001), réalisé par Frank Oz, raconte l'histoire de Nick Wells (Robert De Niro), un cambrioleur chevronné qui accepte un ultime casse avant sa retraite.",
                "category" => "Action"
            ],
            [
                "title" => "Shutter island",
                "description" => "In 1954, U.S. Marshal Edward Teddy Daniels and his new partner, Chuck Aule, travel to Ashecliffe Hospital on Shutter Island to investigate how patient Rachel Solando—who drowned her three children—vanished from a locked room. ",
                "category" => "Thriller"
            ],
            [
                "title" => "Star wars",
                "description" => "Star Wars est une saga de science-fantasy créée par George Lucas en 1977, centrée sur le conflit galactique entre les chevaliers Jedi (liés au côté lumineux de la Force) et les seigneurs Sith (liés au côté obscur). L'histoire suit notamment l'ascension, la chute et la rédemption de la famille Skywalker à travers plusieurs époques.",
                "category" => "Science-fiction"
            ],
            [
                "title" => "Rush hour",
                "description" => "Rush Hour is a 1998 action comedy directed by Brett Ratner in which Hong Kong Inspector Lee (Jackie Chan) and loudmouthed LAPD Detective James Carter (Chris Tucker) team up in Los Angeles to rescue the kidnapped daughter of Chinese Consul Solon Han.",
                "category" => "Action"
            ],
        ];
    
        foreach($data as $row) {
            $movie = new Movie();
            $movie->setTitle($row['title']);
            $movie->setDescription($row["description"]);
            $category = $manager->getRepository(Category::class)->findOneBy([
                'name' => $row['category']
            ]);

            if (!$category) {
                throw new \RuntimeException('Category not found: '.$row['category']);
            }

            $movie->setCategory($category);

            $manager->persist($movie);
        }

        $manager->flush();
    }
}
