<script lang="ts">
	import { Header, Footer } from '$lib';

	const values = [
		{
			key: 'qualite',
			title: 'Qualité',
			description:
				"L'excellence dans chaque détail, du choix des matériaux aux finitions."
		},
		{
			key: 'rigueur',
			title: 'Rigueur',
			description:
				'Méthodologie stricte et respect absolu des normes de construction.'
		},
		{
			key: 'transparence',
			title: 'Transparence',
			description:
				'Communication claire et honnête à chaque étape de votre projet.'
		},
		{
			key: 'satisfaction',
			title: 'Satisfaction',
			description:
				'Votre sourire à la livraison est notre plus grande récompense.'
		}
	];

	const timeline = [
		{
			year: '2010',
			title: "Création de l'entreprise",
			description:
				"Lancement de MAKTOUM-BTP avec une petite équipe d'artisans passionnés, focus sur la rénovation résidentielle.",
			side: 'left'
		},
		{
			year: '2015',
			title: 'Expansion Commerciale',
			description:
				"Obtention de nos premiers contrats d'infrastructures publiques et ouverture de notre bureau d'études intégré.",
			side: 'right'
		},
		{
			year: '2020',
			title: 'Certification ISO',
			description:
				'Reconnaissance de notre démarche qualité et sécurité. Déploiement de nouvelles technologies de construction.',
			side: 'left'
		}
	];

	const team = [
		{
			name: 'Amadou Diallo',
			role: 'Directeur Général',
			description: "20 ans d'expérience en ingénierie civile.",
			image: '/images/team/jean-dupont.jpg'
		},
		{
			name: 'Fatou Sow',
			role: 'Architecte en Chef',
			description: 'Spécialiste en design durable et éco-construction.',
			image: '/images/team/marie-laurent.jpg'
		},
		{
			name: 'Moussa Ndiaye',
			role: 'Directeur des Travaux',
			description: 'Garant de la qualité et de la sécurité sur nos chantiers.',
			image: '/images/team/alioune-ndiaye.jpg'
		}
	];
</script>

<svelte:head>
	<title>À propos | MAKTOUM-BTP - Notre Histoire & Notre Vision</title>
	<meta
		name="description"
		content="Découvrez MAKTOUM-BTP : notre histoire, notre vision, notre mission et l'équipe passionnée qui bâtit l'avenir du BTP au Sénégal depuis 2010."
	/>
</svelte:head>

<Header />

<main>
	<!-- ═══════════════════════════════════════════════════════════════
	     HERO — À PROPOS
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="relative overflow-hidden bg-neutral-50 pt-28 pb-20 lg:pt-36 lg:pb-28">
		<!-- Décorations géométriques d'arrière-plan -->
		<div class="pointer-events-none absolute top-20 right-0 h-72 w-72 rounded-full bg-accent/5 blur-3xl"></div>
		<div class="pointer-events-none absolute bottom-0 left-0 h-96 w-96 rounded-full bg-primary-100/40 blur-3xl"></div>
		<!-- Lignes architecturales subtiles -->
		<div class="pointer-events-none absolute top-32 left-10 h-40 w-px bg-gradient-to-b from-transparent via-accent/20 to-transparent"></div>
		<div class="pointer-events-none absolute top-48 left-16 h-24 w-px bg-gradient-to-b from-transparent via-accent/10 to-transparent"></div>

		<div class="mx-auto max-w-7xl px-6">
			<div class="grid items-center gap-12 lg:grid-cols-2 lg:gap-20">
				<!-- Texte -->
				<div>
					<span
						class="mb-5 inline-flex items-center gap-2 rounded-full bg-accent/10 px-4 py-1.5 text-sm font-semibold text-accent"
					>
						<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
							<path stroke-linecap="round" stroke-linejoin="round" d="M12 6.042A8.967 8.967 0 006 3.75c-1.052 0-2.062.18-3 .512v14.25A8.987 8.987 0 016 18c2.305 0 4.408.867 6 2.292m0-14.25a8.966 8.966 0 016-2.292c1.052 0 2.062.18 3 .512v14.25A8.987 8.987 0 0018 18a8.967 8.967 0 00-6 2.292m0-14.25v14.25" />
						</svg>
						Notre Histoire
					</span>
					<h1 class="mb-6 text-4xl leading-[1.1] font-black tracking-tight text-dark md:text-5xl lg:text-6xl">
						Bâtir l'avenir<br />
						<span class="font-black italic text-accent">avec excellence</span>
					</h1>
					<p class="mb-8 max-w-lg text-lg leading-relaxed text-neutral-600">
						Depuis notre création, MAKTOUM-BTP s'engage à transformer vos visions
						architecturales en réalités durables. Nous sommes les artisans de vos
						espaces de vie et de travail au Sénégal.
					</p>
					<a
						href="#vision"
						class="inline-flex items-center gap-2 rounded-full bg-accent px-8 py-3.5 text-base font-semibold text-white shadow-lg shadow-accent/30 transition-all hover:bg-accent-dark hover:shadow-xl"
					>
						Découvrir notre vision
						<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
							<path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3" />
						</svg>
					</a>
				</div>

				<!-- Image + badges -->
				<div class="relative">
					<div class="relative overflow-hidden rounded-2xl shadow-2xl">
						<img
							src="/images/hero-villa.jpg"
							alt="Chantier MAKTOUM-BTP - Construction au Sénégal"
							class="aspect-[4/3] w-full object-cover"
							loading="eager"
						/>
						<!-- Badges flottants sur l'image -->
						<div class="absolute top-4 right-4 flex gap-2">
							<span class="rounded-full bg-white/90 px-3 py-1 text-xs font-bold text-dark backdrop-blur-sm">Expertise</span>
							<span class="rounded-full bg-accent px-3 py-1 text-xs font-bold text-white">Innovation</span>
						</div>
					</div>
					<!-- Badge expérience -->
					<div class="absolute -right-2 -bottom-4 rounded-xl bg-white p-4 shadow-xl md:-right-6">
						<div class="flex items-center gap-3">
							<div class="flex h-12 w-12 items-center justify-center rounded-full bg-accent/10">
								<svg class="h-6 w-6 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
									<path stroke-linecap="round" stroke-linejoin="round" d="M12 21v-8.25M15.75 21v-8.25M8.25 21v-8.25M3 9l9-6 9 6m-1.5 12V10.332A48.36 48.36 0 0012 9.75c-2.551 0-5.056.2-7.5.582V21M3 21h18M12 6.75h.008v.008H12V6.75z" />
								</svg>
							</div>
							<div>
								<p class="text-sm font-bold text-dark">EXPERTS</p>
								<p class="text-xs text-neutral-500">+15 Ans</p>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     NOTRE ADN — Vision & Mission
	     ═══════════════════════════════════════════════════════════════ -->
	<section id="vision" class="section-padding-lg bg-white">
		<div class="mx-auto max-w-7xl px-6">
			<!-- Titre -->
			<div class="mx-auto mb-16 max-w-2xl text-center">
				<h2 class="mb-4 text-3xl font-black text-dark md:text-4xl">Notre ADN</h2>
				<p class="text-lg text-neutral-500">
					L'excellence au cœur de chaque fondation. Découvrez ce qui anime
					MAKTOUM-BTP au quotidien.
				</p>
			</div>

			<!-- Vision & Mission -->
			<div class="grid gap-8 md:grid-cols-2">
				<!-- Notre Vision -->
				<div class="relative overflow-hidden rounded-2xl border border-neutral-200 bg-white p-8 transition-shadow hover:shadow-xl">
					<div class="mb-6 flex items-center justify-between">
						<div class="flex h-12 w-12 items-center justify-center rounded-xl bg-accent/10">
							<svg class="h-6 w-6 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
								<path stroke-linecap="round" stroke-linejoin="round" d="M2.036 12.322a1.012 1.012 0 010-.639C3.423 7.51 7.36 4.5 12 4.5c4.638 0 8.573 3.007 9.963 7.178.07.207.07.431 0 .639C20.577 16.49 16.64 19.5 12 19.5c-4.638 0-8.573-3.007-9.963-7.178z" />
								<path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
							</svg>
						</div>
						<div class="flex h-16 w-16 items-center justify-center rounded-full bg-accent/10">
							<svg class="h-8 w-8 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
								<path stroke-linecap="round" stroke-linejoin="round" d="M7.5 3.75H6A2.25 2.25 0 003.75 6v1.5M16.5 3.75H18A2.25 2.25 0 0120.25 6v1.5m0 9V18A2.25 2.25 0 0118 20.25h-1.5m-9 0H6A2.25 2.25 0 013.75 18v-1.5M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
							</svg>
						</div>
					</div>
					<h3 class="mb-3 text-xl font-bold text-dark">Notre Vision</h3>
					<p class="leading-relaxed text-neutral-600">
						Devenir LA référence incontournable du BTP au Sénégal et en Afrique de
						l'Ouest, en alliant innovation technologique et respect des traditions
						architecturales locales.
					</p>
				</div>

				<!-- Notre Mission -->
				<div class="relative overflow-hidden rounded-2xl bg-dark p-8 text-white transition-shadow hover:shadow-xl">
					<div class="mb-6 flex items-center justify-between">
						<div class="flex h-12 w-12 items-center justify-center rounded-xl bg-white/10">
							<svg class="h-6 w-6 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
								<path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75M21 12c0 1.268-.63 2.39-1.593 3.068a3.745 3.745 0 01-1.043 3.296 3.745 3.745 0 01-3.296 1.043A3.745 3.745 0 0112 21c-1.268 0-2.39-.63-3.068-1.593a3.746 3.746 0 01-3.296-1.043 3.745 3.745 0 01-1.043-3.296A3.745 3.745 0 013 12c0-1.268.63-2.39 1.593-3.068a3.745 3.745 0 011.043-3.296 3.746 3.746 0 013.296-1.043A3.746 3.746 0 0112 3c1.268 0 2.39.63 3.068 1.593a3.746 3.746 0 013.296 1.043 3.746 3.746 0 011.043 3.296A3.745 3.745 0 0121 12z" />
							</svg>
						</div>
						<div class="flex h-16 w-16 items-center justify-center rounded-full bg-white/10">
							<svg class="h-8 w-8 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
								<path stroke-linecap="round" stroke-linejoin="round" d="M12 21a9.004 9.004 0 008.716-6.747M12 21a9.004 9.004 0 01-8.716-6.747M12 21c2.485 0 4.5-4.03 4.5-9S14.485 3 12 3m0 18c-2.485 0-4.5-4.03-4.5-9S9.515 3 12 3m0 0a8.997 8.997 0 017.843 4.582M12 3a8.997 8.997 0 00-7.843 4.582m15.686 0A11.953 11.953 0 0112 10.5c-2.998 0-5.74-1.1-7.843-2.918m15.686 0A8.959 8.959 0 0121 12c0 .778-.099 1.533-.284 2.253m0 0A17.919 17.919 0 0112 16.5c-3.162 0-6.133-.815-8.716-2.247m0 0A9.015 9.015 0 013 12c0-1.605.42-3.113 1.157-4.418" />
							</svg>
						</div>
					</div>
					<h3 class="mb-3 text-xl font-bold">Notre Mission</h3>
					<p class="leading-relaxed text-neutral-300">
						Offrir des constructions fiables, esthétiques et durables. Nous nous
						engageons à livrer des projets qui dépassent les attentes, dans le
						respect strict des délais et des normes de sécurité.
					</p>
				</div>
			</div>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     NOS VALEURS FONDAMENTALES
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="section-padding-lg bg-neutral-50">
		<div class="mx-auto max-w-7xl px-6">
			<div class="mx-auto mb-14 max-w-2xl text-center">
				<h2 class="mb-4 text-3xl font-black text-dark md:text-4xl">
					Nos Valeurs Fondamentales
				</h2>
			</div>

			<div class="grid gap-8 sm:grid-cols-2 lg:grid-cols-4">
				{#each values as value}
					<div class="group text-center">
						<div
							class="mx-auto mb-5 flex h-20 w-20 items-center justify-center rounded-2xl border border-neutral-200 bg-white shadow-sm transition-all group-hover:border-accent/30 group-hover:shadow-md"
						>
							{#if value.key === 'qualite'}
								<svg class="h-9 w-9 text-neutral-400 transition-colors group-hover:text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
									<path stroke-linecap="round" stroke-linejoin="round" d="M11.48 3.499a.562.562 0 011.04 0l2.125 5.111a.563.563 0 00.475.345l5.518.442c.499.04.701.663.321.988l-4.204 3.602a.563.563 0 00-.182.557l1.285 5.385a.562.562 0 01-.84.61l-4.725-2.885a.563.563 0 00-.586 0L6.982 20.54a.562.562 0 01-.84-.61l1.285-5.386a.562.562 0 00-.182-.557l-4.204-3.602a.563.563 0 01.321-.988l5.518-.442a.563.563 0 00.475-.345L11.48 3.5z" />
								</svg>
							{:else if value.key === 'rigueur'}
								<svg class="h-9 w-9 text-neutral-400 transition-colors group-hover:text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
									<path stroke-linecap="round" stroke-linejoin="round" d="M10.5 6h9.75M10.5 6a1.5 1.5 0 11-3 0m3 0a1.5 1.5 0 10-3 0M3.75 6H7.5m3 12h9.75m-9.75 0a1.5 1.5 0 01-3 0m3 0a1.5 1.5 0 00-3 0m-3.75 0H7.5m9-6h3.75m-3.75 0a1.5 1.5 0 01-3 0m3 0a1.5 1.5 0 00-3 0m-9.75 0h9.75" />
								</svg>
							{:else if value.key === 'transparence'}
								<svg class="h-9 w-9 text-neutral-400 transition-colors group-hover:text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
									<path stroke-linecap="round" stroke-linejoin="round" d="M20.25 8.511c.884.284 1.5 1.128 1.5 2.097v4.286c0 1.136-.847 2.1-1.98 2.193-.34.027-.68.052-1.02.072v3.091l-3-3c-1.354 0-2.694-.055-4.02-.163a2.115 2.115 0 01-.825-.242m9.345-8.334a2.126 2.126 0 00-.476-.095 48.64 48.64 0 00-8.048 0c-1.131.094-1.976 1.057-1.976 2.192v4.286c0 .837.46 1.58 1.155 1.951m9.345-8.334V6.637c0-1.621-1.152-3.026-2.76-3.235A48.455 48.455 0 0011.25 3c-2.115 0-4.198.137-6.24.402-1.608.209-2.76 1.614-2.76 3.235v6.226c0 1.621 1.152 3.026 2.76 3.235.577.075 1.157.14 1.74.194V21l4.155-4.155" />
								</svg>
							{:else if value.key === 'satisfaction'}
								<svg class="h-9 w-9 text-neutral-400 transition-colors group-hover:text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
									<path stroke-linecap="round" stroke-linejoin="round" d="M12 21a9.004 9.004 0 008.716-6.747M12 21a9.004 9.004 0 01-8.716-6.747M12 21c2.485 0 4.5-4.03 4.5-9S14.485 3 12 3m0 18c-2.485 0-4.5-4.03-4.5-9S9.515 3 12 3m0 0a8.997 8.997 0 017.843 4.582M12 3a8.997 8.997 0 00-7.843 4.582m15.686 0A11.953 11.953 0 0112 10.5c-2.998 0-5.74-1.1-7.843-2.918m15.686 0A8.959 8.959 0 0121 12c0 .778-.099 1.533-.284 2.253m0 0A17.919 17.919 0 0112 16.5c-3.162 0-6.133-.815-8.716-2.247m0 0A9.015 9.015 0 013 12c0-1.605.42-3.113 1.157-4.418" />
								</svg>
							{/if}
						</div>
						<h3 class="mb-2 text-lg font-bold text-dark">{value.title}</h3>
						<p class="text-sm leading-relaxed text-neutral-500">{value.description}</p>
					</div>
				{/each}
			</div>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     NOTRE ÉVOLUTION — Timeline
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="section-padding-lg bg-white">
		<div class="mx-auto max-w-7xl px-6">
			<div class="mx-auto mb-16 max-w-2xl text-center">
				<h2 class="mb-4 text-3xl font-black text-dark md:text-4xl">
					Notre Évolution
				</h2>
				<p class="text-lg text-neutral-500">
					L'histoire de MAKTOUM-BTP, bâtie pierre par pierre.
				</p>
			</div>

			<!-- Timeline -->
			<div class="relative mx-auto max-w-3xl">
				<!-- Ligne centrale -->
				<div class="absolute top-0 left-1/2 h-full w-px -translate-x-1/2 bg-neutral-200"></div>

				{#each timeline as event, i}
					<div class="relative mb-12 flex items-start last:mb-0 {event.side === 'right' ? 'flex-row-reverse' : ''}">
						<!-- Carte -->
						<div class="w-5/12 {event.side === 'right' ? 'text-left' : 'text-right'}">
							<div class="rounded-2xl border border-neutral-200 bg-white p-6 shadow-sm transition-shadow hover:shadow-lg">
								<span class="mb-2 inline-block rounded-lg bg-accent px-3 py-1 text-sm font-bold text-white">
									{event.year}
								</span>
								<h3 class="mb-2 text-lg font-bold text-dark">{event.title}</h3>
								<p class="text-sm leading-relaxed text-neutral-500">
									{event.description}
								</p>
							</div>
						</div>

						<!-- Point central -->
						<div class="absolute left-1/2 flex -translate-x-1/2 items-center justify-center">
							<div class="h-4 w-4 rounded-full border-4 border-accent bg-white"></div>
						</div>

						<!-- Espace opposé -->
						<div class="w-5/12"></div>
					</div>
				{/each}
			</div>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     L'ÉQUIPE DIRIGEANTE
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="section-padding-lg bg-neutral-50">
		<div class="mx-auto max-w-7xl px-6">
			<div class="mb-12 flex flex-wrap items-end justify-between gap-4">
				<div>
					<h2 class="mb-3 text-3xl font-black text-dark md:text-4xl">
						L'Équipe Dirigeante
					</h2>
					<p class="max-w-lg text-neutral-500">
						Des experts passionnés qui guident la vision de MAKTOUM-BTP vers
						l'excellence architecturale.
					</p>
				</div>
				<a
					href="/contact"
					class="inline-flex items-center gap-2 font-semibold text-accent transition-colors hover:text-accent-dark"
				>
					Rejoindre l'équipe
					<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
						<path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3" />
					</svg>
				</a>
			</div>

			<div class="grid gap-8 md:grid-cols-3">
				{#each team as member}
					<div class="group">
						<div class="mb-5 overflow-hidden rounded-2xl">
							<img
								src={member.image}
								alt={member.name}
								class="aspect-[3/4] w-full object-cover transition-transform duration-500 group-hover:scale-105"
								loading="lazy"
							/>
						</div>
						<h3 class="text-lg font-bold text-dark">{member.name}</h3>
						<p class="mb-1 text-sm font-semibold text-accent">{member.role}</p>
						<p class="text-sm text-neutral-500">{member.description}</p>
					</div>
				{/each}
			</div>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     CTA — CONTACT
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="relative overflow-hidden py-20">
		<div class="absolute inset-0 bg-gradient-to-r from-accent via-accent-dark to-primary-900"></div>
		<div class="absolute inset-0 bg-[url('data:image/svg+xml,%3Csvg%20width%3D%2260%22%20height%3D%2260%22%20viewBox%3D%220%200%2060%2060%22%20xmlns%3D%22http%3A//www.w3.org/2000/svg%22%3E%3Cg%20fill%3D%22none%22%20fill-rule%3D%22evenodd%22%3E%3Cg%20fill%3D%22%23ffffff%22%20fill-opacity%3D%220.05%22%3E%3Cpath%20d%3D%22M36%2034v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6%2034v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6%204V0H4v4H0v2h4v4h2V6h4V4H6z%22/%3E%3C/g%3E%3C/g%3E%3C/svg%3E')] opacity-30"></div>
		<div class="relative mx-auto max-w-3xl px-6 text-center">
			<h2 class="mb-4 text-3xl font-black text-white md:text-4xl">
				Prêt à construire avec nous ?
			</h2>
			<p class="mb-8 text-lg text-white/80">
				Parlez-nous de votre projet. Notre équipe d'experts est prête à vous
				accompagner de A à Z.
			</p>
			<div class="flex flex-wrap justify-center gap-4">
				<a
					href="/devis"
					class="inline-flex items-center gap-2 rounded-full bg-white px-8 py-3.5 text-base font-semibold text-accent shadow-lg transition-all hover:shadow-xl"
				>
					Demander un devis gratuit
				</a>
				<a
					href="https://wa.me/221777424556"
					target="_blank"
					rel="noopener noreferrer"
					class="inline-flex items-center gap-2 rounded-full border-2 border-white px-8 py-3.5 text-base font-semibold text-white transition-all hover:bg-white hover:text-accent"
				>
					<svg class="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
						<path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
					</svg>
					Nous contacter
				</a>
			</div>
		</div>
	</section>
</main>

<Footer />
