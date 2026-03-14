<?php

namespace App\Entity;

use App\Repository\CreativeTeamRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: CreativeTeamRepository::class)]
class CreativeTeam
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    #[ORM\Column]
    private string $name;

//    #[ORM\ManyToOne(targetEntity: Branch::class, inversedBy: 'creativeTeams')]
//    #[ORM\JoinColumn(nullable: false)]
//    private Branch $branch;

    #[ORM\Column(type: 'text', nullable: true)]
    private ?string $description = null;

    #[ORM\Column]
    private string $timetable;

    #[ORM\Column]
    private string $director;

    #[ORM\Column(nullable: true)]
    private ?string $phone = null;

    #[ORM\Column(nullable: true)]
    private ?string $email = null;

    #[ORM\Column(nullable: true)]
    private ?string $linkVK = null;

    #[ORM\Column(nullable: true)]
    private ?string $linkRutube = null;

//    #[ORM\OneToMany(mappedBy: 'creativeTeam', targetEntity: Media::class, cascade: ['persist', 'remove'])]
//    private Collection $media;

//    #[ORM\OneToMany(mappedBy: 'creativeTeam', targetEntity: Event::class)]
//    private Collection $events;

}
