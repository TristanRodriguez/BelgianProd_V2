<?php

namespace App\Form;

use App\Entity\Actor;
use App\Form\ActorType;
use App\Entity\Category;
use App\Entity\Movie;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Form\Extension\Core\Type\CollectionType;

class MovieType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('title')
            ->add('description')
            ->add('category', EntityType::class, [
                'class' => Category::class,
                'choice_label' => 'name',
            ]);

        if ($options['edit_mode']) {

            // Sélectionner des acteurs existants
            $builder->add('actors', EntityType::class, [
                'class' => Actor::class,
                'choice_label' => function (Actor $actor) {
                    return $actor->getFirstname() . ' ' . $actor->getLastname();
                },
                'multiple' => true,
                'expanded' => false,
                'required' => false,
            ]);

        } else {

            // Ajouter de nouveaux acteurs
            $builder->add('actors', CollectionType::class, [
                'entry_type' => ActorType::class,
                'entry_options' => [
                    'label' => false,
                ],
                'allow_add' => true,
                'allow_delete' => true,
                'by_reference' => false,
            ]);
        }
    }

    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => Movie::class,
            'edit_mode' => false,
        ]);
    }
}
