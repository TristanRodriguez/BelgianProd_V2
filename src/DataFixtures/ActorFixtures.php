<?php

namespace App\DataFixtures;

use App\Entity\Actor;
use App\Entity\Movie;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Common\DataFixtures\DependentFixtureInterface;
use Doctrine\Persistence\ObjectManager;

class ActorFixtures extends Fixture implements DependentFixtureInterface
{
    public function getDependencies(): array
    {
        return [
            MovieFixtures::class,
        ];
    }

    public function load(ObjectManager $manager): void
    {

        $data = [
            [
                "firstname" => "Jacky",
                "lastname" => "Chang",
                "birthDate" => "18/02/1959",
                "sexe" => "M",
                "movies" => ["Rush hour"]
            ],
            [
                "firstname" => "Chris",
                "lastname" => "Tucker",
                "birthDate" => "09/05/1975",
                "sexe" => "M",
                "movies" => ["Rush hour"]
            ],
            [
                "firstname" => "Léonardo",
                "lastname" => "Dicaprio",
                "birthDate" => "16/09/1972",
                "sexe" => "M",
                "movies" => ["Shutter island"]
            ],
            [
                "firstname" => "Nathalie",
                "lastname" => "Portman",
                "birthDate" => "07/09/1981",
                "sexe" => "F",
                "movies" => ["Star wars"]
            ],
            [
                "firstname" => "Sigourney",
                "lastname" => "Weaver",
                "birthDate" => "08/10/1949",
                "sexe" => "F",
                "movies" => ["Avatar"]
            ],
            [
                "firstname" => "Mickeal",
                "lastname" => "Douglas",
                "birthDate" => "18/06/1967",
                "sexe" => "M",
                "movies" => ["The score"]
            ],
        ];
        

        foreach($data as $row) {
            $actor = new Actor();
            $actor->setFirstname($row['firstname']);
            $actor->setLastname($row['lastname']);
            $actor->setBirthDate(\DateTimeImmutable::createFromFormat('!d/m/Y', $row['birthDate']));
            $actor->setSexe($row['sexe']);

            foreach ($row['movies'] as $movieTitle) {
                $movie = $manager->getRepository(Movie::class)->findOneBy([
                    'title' => $movieTitle
                ]);

                if (!$movie) {
                    throw new \RuntimeException('Movie not found: '.$movieTitle);
                }

                $actor->addMovie($movie);
            }

            $manager->persist($actor);
        }

        $manager->flush();
    }
}
