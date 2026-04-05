<script lang="ts">
	import { Header, Footer } from '$lib';

	let formData = $state({
		fullName: '',
		email: '',
		phone: '',
		projectType: '',
		budget: '',
		description: ''
	});

	let submitting = $state(false);
	let submitted = $state(false);
	let errorMsg = $state('');

	const projectTypes = [
		'Construction neuve',
		'Gros œuvre',
		'Rénovation',
		'Extension & Surélévation',
		'Aménagement intérieur',
		'Aménagement extérieur',
		'Étude & Conception',
		'Autre'
	];

	const budgetRanges = [
		'Moins de 10 000 000 FCFA',
		'10 – 30 000 000 FCFA',
		'30 – 60 000 000 FCFA',
		'60 – 100 000 000 FCFA',
		'Plus de 100 000 000 FCFA',
		'Je ne sais pas encore'
	];


	async function handleSubmit(e: SubmitEvent) {
		e.preventDefault();
		submitting = true;
		errorMsg = '';

		try {
			const res = await fetch('https://formspree.io/f/mlgoagne', {
				method: 'POST',
				headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' },
				body: JSON.stringify({
					name: formData.fullName,
					_replyto: formData.email,
					email: formData.email,
					phone: formData.phone,
					projectType: formData.projectType,
					budget: formData.budget,
					message: formData.description,
					_subject: `Nouveau devis - ${formData.projectType || 'Projet'} - ${formData.fullName}`
				})
			});

			if (res.ok) {
				submitted = true;
			} else {
				const data = await res.json().catch(() => null);
				const detail = data?.errors?.map((e: any) => e.message).join(', ') || '';
				throw new Error(detail || `Erreur ${res.status}`);
			}
		} catch (err: any) {
			errorMsg = err?.message
				? `Erreur : ${err.message}. Veuillez réessayer ou nous contacter directement.`
				: "Une erreur est survenue. Veuillez réessayer ou nous contacter directement.";
		} finally {
			submitting = false;
		}
	}
</script>

<svelte:head>
	<title>Demander un Devis Gratuit | MAKTOUM-BTP - Construction au Sénégal</title>
	<meta
		name="description"
		content="Obtenez un devis gratuit et sans engagement pour votre projet de construction au Sénégal. Réponse sous 24h par nos experts BTP à Dakar et Thiès."
	/>
	<meta
		name="keywords"
		content="devis construction Sénégal, devis BTP Dakar, estimation travaux Thiès, devis gratuit construction, prix construction Sénégal"
	/>
</svelte:head>

<Header />

<main class="bg-neutral-50 pt-24 pb-0">
	<!-- ═══════════════════════════════════════════════════════════════
	     FORMULAIRE + SIDEBAR
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="mx-auto max-w-7xl px-6 py-12 lg:py-16">
		<div class="grid gap-12 lg:grid-cols-[340px_1fr] lg:gap-16">
			<!-- ─── SIDEBAR GAUCHE ─── -->
			<div class="lg:sticky lg:top-28 lg:self-start">
				<h1 class="mb-4 text-3xl font-black leading-tight tracking-tight text-dark md:text-4xl">
					Parlez-nous de<br />votre projet
				</h1>
				<p class="mb-8 leading-relaxed text-neutral-600">
					Remplissez ce formulaire détaillé pour nous aider à comprendre vos besoins.
					Notre équipe d'experts vous recontactera sous <strong class="text-dark">24h</strong> avec une
					estimation précise.
				</p>

				<!-- Avantages -->
				<div class="mb-10 space-y-5">
					<div class="flex items-start gap-4">
						<div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-blue-100">
							<svg class="h-5 w-5 text-blue-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
								<path stroke-linecap="round" stroke-linejoin="round" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
							</svg>
						</div>
						<div>
							<p class="text-sm font-bold text-dark">Réponse Rapide</p>
							<p class="text-sm text-neutral-500">Retour sous 24 à 48 heures ouvrées.</p>
						</div>
					</div>

					<div class="flex items-start gap-4">
						<div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-accent/10">
							<svg class="h-5 w-5 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
								<path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
							</svg>
						</div>
						<div>
							<p class="text-sm font-bold text-dark">Devis 100% Gratuit</p>
							<p class="text-sm text-neutral-500">Sans aucun engagement de votre part.</p>
						</div>
					</div>

					<div class="flex items-start gap-4">
						<div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-purple-100">
							<svg class="h-5 w-5 text-purple-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
								<path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4M7.835 4.697a3.42 3.42 0 001.946-.806 3.42 3.42 0 014.438 0 3.42 3.42 0 001.946.806 3.42 3.42 0 013.138 3.138 3.42 3.42 0 00.806 1.946 3.42 3.42 0 010 4.438 3.42 3.42 0 00-.806 1.946 3.42 3.42 0 01-3.138 3.138 3.42 3.42 0 00-1.946.806 3.42 3.42 0 01-4.438 0 3.42 3.42 0 00-1.946-.806 3.42 3.42 0 01-3.138-3.138 3.42 3.42 0 00-.806-1.946 3.42 3.42 0 010-4.438 3.42 3.42 0 00.806-1.946 3.42 3.42 0 013.138-3.138z" />
							</svg>
						</div>
						<div>
							<p class="text-sm font-bold text-dark">Expertise Certifiée</p>
							<p class="text-sm text-neutral-500">Garantie décennale sur tous nos travaux.</p>
						</div>
					</div>
				</div>

				<!-- Certifications -->
				<div class="rounded-xl border border-neutral-200 bg-white p-5">
					<p class="mb-3 text-xs font-semibold tracking-widest text-neutral-400 uppercase">
						Nos certifications
					</p>
					<div class="flex items-center gap-5">
						<span class="text-2xl font-black text-neutral-700">ISO</span>
						<span class="text-xl font-bold text-neutral-500">NF</span>
						<span class="text-xl font-bold text-neutral-500">RGE</span>
					</div>
				</div>
			</div>

			<!-- ─── FORMULAIRE PRINCIPAL ─── -->
			{#if submitted}
				<!-- Message de succès -->
				<div class="flex flex-col items-center justify-center rounded-2xl border border-green-200 bg-green-50 p-12 text-center">
					<div class="mb-6 flex h-20 w-20 items-center justify-center rounded-full bg-green-100">
						<svg class="h-10 w-10 text-green-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
							<path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7" />
						</svg>
					</div>
					<h2 class="mb-3 text-2xl font-black text-dark">Demande envoyée avec succès !</h2>
					<p class="mb-6 max-w-md leading-relaxed text-neutral-600">
						Merci pour votre confiance. Un expert MAKTOUM-BTP analysera votre projet et vous
							recontactera sous <strong>24 à 48 heures</strong> avec une estimation détaillée.
					</p>
					<a
						href="/"
						class="inline-flex items-center gap-2 rounded-full bg-accent px-8 py-3 text-sm font-semibold text-white transition-all hover:bg-accent-dark"
					>
						Retour à l'accueil
					</a>
				</div>
			{:else}
				<form onsubmit={handleSubmit} class="space-y-8">
					<!-- ── Informations Personnelles ── -->
					<div class="rounded-2xl border border-neutral-200 bg-white p-6 shadow-sm md:p-8">
						<div class="mb-6 flex items-center gap-3">
							<svg class="h-5 w-5 text-neutral-400" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
								<path stroke-linecap="round" stroke-linejoin="round" d="M15.75 6a3.75 3.75 0 11-7.5 0 3.75 3.75 0 017.5 0zM4.501 20.118a7.5 7.5 0 0114.998 0A17.933 17.933 0 0112 21.75c-2.676 0-5.216-.584-7.499-1.632z" />
							</svg>
							<h2 class="text-lg font-bold text-dark">Informations Personnelles</h2>
						</div>

						<div class="grid gap-5 md:grid-cols-2">
							<div>
								<label for="fullName" class="mb-1.5 block text-sm font-medium text-dark">
									Nom complet <span class="text-red-500">*</span>
								</label>
								<input
									id="fullName"
									type="text"
									required
									placeholder="Moussa Fall"
									bind:value={formData.fullName}
									class="w-full rounded-lg border border-neutral-300 px-4 py-3 text-sm text-dark placeholder:text-neutral-400 transition-colors focus:border-accent focus:ring-2 focus:ring-accent/20 focus:outline-none"
								/>
							</div>
							<div>
								<label for="email" class="mb-1.5 block text-sm font-medium text-dark">
									Adresse Email <span class="text-red-500">*</span>
								</label>
								<input
									id="email"
									type="email"
									required
									placeholder="moussa.fall@email.com"
									bind:value={formData.email}
									class="w-full rounded-lg border border-neutral-300 px-4 py-3 text-sm text-dark placeholder:text-neutral-400 transition-colors focus:border-accent focus:ring-2 focus:ring-accent/20 focus:outline-none"
								/>
							</div>
						</div>

						<div class="mt-5">
							<label for="phone" class="mb-1.5 block text-sm font-medium text-dark">
								Numéro de téléphone <span class="text-red-500">*</span>
							</label>
							<input
								id="phone"
								type="tel"
								required
									placeholder="77 000 00 00"
								bind:value={formData.phone}
								class="w-full rounded-lg border border-neutral-300 px-4 py-3 text-sm text-dark placeholder:text-neutral-400 transition-colors focus:border-accent focus:ring-2 focus:ring-accent/20 focus:outline-none md:max-w-sm"
							/>
						</div>
					</div>

					<!-- ── Détails du Projet ── -->
					<div class="rounded-2xl border border-neutral-200 bg-white p-6 shadow-sm md:p-8">
						<div class="mb-6 flex items-center gap-3">
							<svg class="h-5 w-5 text-neutral-400" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
								<path stroke-linecap="round" stroke-linejoin="round" d="M11.42 15.17l-5.645 3.026a.75.75 0 01-1.088-.791l1.08-6.294L1.26 6.825a.75.75 0 01.416-1.28l6.32-.919L10.818.67a.75.75 0 011.345 0l2.822 5.957 6.32.919a.75.75 0 01.416 1.28l-4.506 4.286 1.08 6.294a.75.75 0 01-1.088.791L11.42 15.17z" />
							</svg>
							<h2 class="text-lg font-bold text-dark">Détails du Projet</h2>
						</div>

						<div class="space-y-5">
							<div>
								<label for="projectType" class="mb-1.5 block text-sm font-medium text-dark">
									Type de projet <span class="text-red-500">*</span>
								</label>
								<div class="relative">
									<select
										id="projectType"
										required
										bind:value={formData.projectType}
										class="w-full appearance-none rounded-lg border border-neutral-300 bg-white px-4 py-3 pr-10 text-sm text-dark transition-colors focus:border-accent focus:ring-2 focus:ring-accent/20 focus:outline-none"
									>
										<option value="" disabled>Sélectionnez un type de projet...</option>
										{#each projectTypes as type}
											<option value={type}>{type}</option>
										{/each}
									</select>
									<svg class="pointer-events-none absolute top-3.5 right-3 h-5 w-5 text-neutral-400" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
										<path stroke-linecap="round" stroke-linejoin="round" d="M19 9l-7 7-7-7" />
									</svg>
								</div>
							</div>

							<div>
								<label for="budget" class="mb-1.5 block text-sm font-medium text-dark">
									Budget estimé <span class="text-neutral-400">(Optionnel)</span>
								</label>
								<div class="relative">
									<select
										id="budget"
										bind:value={formData.budget}
										class="w-full appearance-none rounded-lg border border-neutral-300 bg-white px-4 py-3 pr-10 text-sm text-dark transition-colors focus:border-accent focus:ring-2 focus:ring-accent/20 focus:outline-none"
									>
										<option value="" disabled>Sélectionnez une fourchette...</option>
										{#each budgetRanges as range}
											<option value={range}>{range}</option>
										{/each}
									</select>
									<svg class="pointer-events-none absolute top-3.5 right-3 h-5 w-5 text-neutral-400" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
										<path stroke-linecap="round" stroke-linejoin="round" d="M19 9l-7 7-7-7" />
									</svg>
								</div>
							</div>

							<div>
								<label for="description" class="mb-1.5 block text-sm font-medium text-dark">
									Description détaillée <span class="text-red-500">*</span>
								</label>
								<p class="mb-2 text-xs text-neutral-400">
									Décrivez vos besoins, la surface concernée, les matériaux souhaités…
								</p>
								<textarea
									id="description"
									required
									rows="5"
									placeholder="Décrivez votre projet ici..."
									bind:value={formData.description}
									class="w-full resize-y rounded-lg border border-neutral-300 px-4 py-3 text-sm text-dark placeholder:text-neutral-400 transition-colors focus:border-accent focus:ring-2 focus:ring-accent/20 focus:outline-none"
								></textarea>
							</div>
						</div>
					</div>

					<!-- ── Erreur ── -->
					{#if errorMsg}
						<div class="flex items-center gap-3 rounded-xl border border-red-200 bg-red-50 px-5 py-4">
							<svg class="h-5 w-5 shrink-0 text-red-500" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
								<path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m9-.75a9 9 0 11-18 0 9 9 0 0118 0zm-9 3.75h.008v.008H12v-.008z" />
							</svg>
							<p class="text-sm text-red-700">{errorMsg}</p>
						</div>
					{/if}

					<!-- ── Soumettre ── -->
					<div class="flex flex-col items-end gap-3">
						<button
							type="submit"
							disabled={submitting}
							class="inline-flex items-center gap-2.5 rounded-full bg-accent px-8 py-3.5 text-base font-semibold text-white shadow-lg shadow-accent/30 transition-all hover:bg-accent-dark hover:shadow-xl disabled:cursor-not-allowed disabled:opacity-60"
						>
							{#if submitting}
								<svg class="h-5 w-5 animate-spin" fill="none" viewBox="0 0 24 24">
									<circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
									<path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
								</svg>
								Envoi en cours…
							{:else}
								Recevoir mon devis
								<svg class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
									<path stroke-linecap="round" stroke-linejoin="round" d="M6 12L3.269 3.126A59.768 59.768 0 0121.485 12 59.77 59.77 0 013.27 20.876L5.999 12zm0 0h7.5" />
								</svg>
							{/if}
						</button>
						<p class="text-xs text-neutral-400">
							Vos données sont sécurisées et ne seront utilisées que dans le cadre de votre demande de devis.
						</p>
					</div>
				</form>
			{/if}
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     PROCESSUS EN 3 ÉTAPES
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="border-t border-neutral-200 bg-white py-16">
		<div class="mx-auto max-w-5xl px-6">
			<h2 class="mb-12 text-center text-2xl font-black tracking-tight text-dark md:text-3xl">
				Comment ça fonctionne ?
			</h2>
			<div class="grid gap-8 md:grid-cols-3">
				<!-- Étape 1 -->
				<div class="text-center">
					<div class="mx-auto mb-4 flex h-14 w-14 items-center justify-center rounded-full bg-accent/10">
						<span class="text-xl font-black text-accent">1</span>
					</div>
					<h3 class="mb-2 text-base font-bold text-dark">Décrivez votre projet</h3>
					<p class="text-sm leading-relaxed text-neutral-500">
						Remplissez le formulaire avec les détails de votre projet : type, budget, besoins spécifiques.
					</p>
				</div>
				<!-- Étape 2 -->
				<div class="text-center">
					<div class="mx-auto mb-4 flex h-14 w-14 items-center justify-center rounded-full bg-accent/10">
						<span class="text-xl font-black text-accent">2</span>
					</div>
					<h3 class="mb-2 text-base font-bold text-dark">Analyse par nos experts</h3>
					<p class="text-sm leading-relaxed text-neutral-500">
						Un ingénieur dédié étudie votre demande et prépare une estimation personnalisée sous 24 à 48h.
					</p>
				</div>
				<!-- Étape 3 -->
				<div class="text-center">
					<div class="mx-auto mb-4 flex h-14 w-14 items-center justify-center rounded-full bg-accent/10">
						<span class="text-xl font-black text-accent">3</span>
					</div>
					<h3 class="mb-2 text-base font-bold text-dark">Recevez votre devis</h3>
					<p class="text-sm leading-relaxed text-neutral-500">
						Vous recevez un devis clair, détaillé et sans engagement. On en discute ensemble si besoin.
					</p>
				</div>
			</div>
		</div>
	</section>
</main>

<Footer />
