<script lang="ts">
	import { Header, Footer } from '$lib';

	let formData = $state({
		fullName: '',
		phone: '',
		email: '',
		subject: '',
		message: ''
	});

	let submitting = $state(false);
	let submitted = $state(false);
	let errorMsg = $state('');

	const subjects = [
		'Construction neuve',
		'Gros œuvre',
		'Rénovation',
		'Extension & Surélévation',
		'Aménagement intérieur',
		'Aménagement extérieur',
		'Étude & Conception',
		'Demande de devis',
		'Autre'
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
					phone: formData.phone,
					email: formData.email,
					subject: formData.subject,
					message: formData.message
				})
			});
			if (res.ok) {
				submitted = true;
			} else {
				throw new Error('Erreur serveur');
			}
		} catch {
			errorMsg = "Une erreur est survenue. Veuillez réessayer ou nous contacter directement par téléphone.";
		} finally {
			submitting = false;
		}
	}
</script>

<svelte:head>
	<title>Contact | MAKTOUM-BTP - Construction au Sénégal</title>
	<meta
		name="description"
		content="Contactez MAKTOUM-BTP pour vos projets de construction, rénovation et génie civil à Thiès, Dakar et partout au Sénégal. Réponse rapide par téléphone, WhatsApp ou email."
	/>
	<meta
		name="keywords"
		content="contact MAKTOUM-BTP, construction Thiès, BTP Sénégal, devis construction, contacter entreprise BTP"
	/>
</svelte:head>

<Header />

<main>
	<!-- ═══════════════════════════════════════════════════════════════
	     HERO
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="relative overflow-hidden bg-neutral-50 pt-28 pb-16 lg:pt-36 lg:pb-20">
		<div class="pointer-events-none absolute top-20 right-0 h-96 w-96 rounded-full bg-accent/5 blur-3xl"></div>
		<div class="pointer-events-none absolute bottom-0 left-0 h-72 w-72 rounded-full bg-primary-100/30 blur-3xl"></div>

		<div class="mx-auto max-w-7xl px-6 text-center">
			<!-- Badge -->
			<span class="mb-5 inline-flex items-center gap-2 rounded-full bg-accent/10 px-4 py-1.5 text-sm font-semibold text-accent">
				<span class="h-2 w-2 rounded-full bg-accent"></span>
				Contactez-nous
			</span>

			<h1 class="mb-6 text-4xl leading-[1.1] font-black tracking-tight text-dark md:text-5xl lg:text-6xl">
				Construisons ensemble<br />
				<span class="text-accent">votre projet</span>
			</h1>
			<p class="mx-auto max-w-2xl text-lg leading-relaxed text-neutral-600">
				Notre équipe d'experts est à votre disposition pour discuter de vos besoins en
				construction, rénovation et génie civil à Dakar, Thiès et partout au Sénégal.
			</p>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     CONTACT CARDS + FORMULAIRE
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="mx-auto max-w-7xl px-6 py-12 lg:py-16">
		<div class="grid gap-10 lg:grid-cols-[320px_1fr] lg:gap-14">
			<!-- ─── COLONNE GAUCHE : INFOS CONTACT ─── -->
			<div class="space-y-5">
				<!-- Téléphone -->
				<div class="rounded-2xl border border-neutral-200 bg-white p-6 shadow-sm transition-shadow hover:shadow-md">
					<div class="mb-3 flex items-center gap-3">
						<div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-accent/10">
							<svg class="h-5 w-5 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
								<path stroke-linecap="round" stroke-linejoin="round" d="M2.25 6.75c0 8.284 6.716 15 15 15h2.25a2.25 2.25 0 002.25-2.25v-1.372c0-.516-.351-.966-.852-1.091l-4.423-1.106c-.44-.11-.902.055-1.173.417l-.97 1.293c-.282.376-.769.542-1.21.38a12.035 12.035 0 01-7.143-7.143c-.162-.441.004-.928.38-1.21l1.293-.97c.363-.271.527-.734.417-1.173L6.963 3.102a1.125 1.125 0 00-1.091-.852H4.5A2.25 2.25 0 002.25 4.5v2.25z" />
							</svg>
						</div>
						<span class="text-xs font-semibold tracking-widest text-neutral-400 uppercase">Téléphone</span>
					</div>
					<p class="mb-2 text-xl font-black text-dark">77 742 45 56</p>
					<a
						href="tel:+221777424556"
						class="inline-flex items-center gap-1 text-sm font-semibold text-accent transition-colors hover:text-accent-dark"
					>
						Appeler maintenant
						<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
							<path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3" />
						</svg>
					</a>
				</div>

				<!-- Email -->
				<div class="rounded-2xl border border-neutral-200 bg-white p-6 shadow-sm transition-shadow hover:shadow-md">
					<div class="mb-3 flex items-center gap-3">
						<div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-blue-100">
							<svg class="h-5 w-5 text-blue-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
								<path stroke-linecap="round" stroke-linejoin="round" d="M21.75 6.75v10.5a2.25 2.25 0 01-2.25 2.25h-15a2.25 2.25 0 01-2.25-2.25V6.75m19.5 0A2.25 2.25 0 0019.5 4.5h-15a2.25 2.25 0 00-2.25 2.25m19.5 0v.243a2.25 2.25 0 01-1.07 1.916l-7.5 4.615a2.25 2.25 0 01-2.36 0L3.32 8.91a2.25 2.25 0 01-1.07-1.916V6.75" />
							</svg>
						</div>
						<span class="text-xs font-semibold tracking-widest text-neutral-400 uppercase">Email</span>
					</div>
					<p class="mb-2 text-lg font-bold text-dark">almaktoum.btp15@gmail.com</p>
					<a
						href="mailto:almaktoum.btp15@gmail.com"
						class="inline-flex items-center gap-1 text-sm font-semibold text-accent transition-colors hover:text-accent-dark"
					>
						Envoyer un message
						<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
							<path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3" />
						</svg>
					</a>
				</div>

				<!-- WhatsApp -->
				<div class="rounded-2xl border border-neutral-200 bg-white p-6 shadow-sm transition-shadow hover:shadow-md">
					<div class="mb-3 flex items-center gap-3">
						<div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-green-100">
							<svg class="h-5 w-5 text-green-600" fill="currentColor" viewBox="0 0 24 24">
								<path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
							</svg>
						</div>
						<span class="text-xs font-semibold tracking-widest text-neutral-400 uppercase">WhatsApp</span>
					</div>
					<p class="mb-2 text-lg font-bold text-dark">Support rapide</p>
					<a
						href="https://wa.me/221777424556"
						target="_blank"
						rel="noopener noreferrer"
						class="inline-flex items-center gap-1 text-sm font-semibold text-green-600 transition-colors hover:text-green-700"
					>
						Discuter sur WhatsApp
						<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
							<path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3" />
						</svg>
					</a>
				</div>

				<!-- Carte / Localisation -->
				<div class="overflow-hidden rounded-2xl border border-neutral-200 bg-white shadow-sm">
					<iframe
						title="Localisation MAKTOUM-BTP - Mbour 4, Thiès"
						src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d15355.57!2d-16.926!3d14.79!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0xe3578d3b!2sMbour%204%2C%20Thi%C3%A8s%2C%20S%C3%A9n%C3%A9gal!5e0!3m2!1sfr!2ssn!4v1700000000000!5m2!1sfr!2ssn"
						class="h-48 w-full border-0"
						allowfullscreen
						loading="lazy"
						referrerpolicy="no-referrer-when-downgrade"
					></iframe>
				</div>
			</div>

			<!-- ─── COLONNE DROITE : FORMULAIRE ─── -->
			{#if submitted}
				<div class="flex flex-col items-center justify-center rounded-2xl border border-green-200 bg-green-50 p-12 text-center">
					<div class="mb-6 flex h-20 w-20 items-center justify-center rounded-full bg-green-100">
						<svg class="h-10 w-10 text-green-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
							<path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7" />
						</svg>
					</div>
					<h2 class="mb-3 text-2xl font-black text-dark">Message envoyé !</h2>
					<p class="mb-6 max-w-md leading-relaxed text-neutral-600">
						Merci pour votre message. Notre équipe vous répondra dans les plus brefs délais,
						généralement sous <strong>24 heures</strong>.
					</p>
					<a
						href="/"
						class="inline-flex items-center gap-2 rounded-full bg-accent px-8 py-3 text-sm font-semibold text-white transition-all hover:bg-accent-dark"
					>
						Retour à l'accueil
					</a>
				</div>
			{:else}
				<div class="rounded-2xl border border-neutral-200 bg-white p-6 shadow-sm md:p-8">
					<h2 class="mb-2 text-2xl font-black text-dark">Envoyez-nous un message</h2>
					<p class="mb-8 text-sm leading-relaxed text-neutral-500">
						Remplissez le formulaire ci-dessous et nous vous répondrons dans les plus brefs
						délais.
					</p>

					<form onsubmit={handleSubmit} class="space-y-5">
						<!-- Nom + Téléphone -->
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
								<label for="phone" class="mb-1.5 block text-sm font-medium text-dark">
									Téléphone <span class="text-red-500">*</span>
								</label>
								<input
									id="phone"
									type="tel"
									required
									placeholder="77 000 00 00"
									bind:value={formData.phone}
									class="w-full rounded-lg border border-neutral-300 px-4 py-3 text-sm text-dark placeholder:text-neutral-400 transition-colors focus:border-accent focus:ring-2 focus:ring-accent/20 focus:outline-none"
								/>
							</div>
						</div>

						<!-- Email -->
						<div>
							<label for="email" class="mb-1.5 block text-sm font-medium text-dark">
								Adresse Email
							</label>
							<input
								id="email"
								type="email"
									placeholder="moussa.fall@email.com"
								bind:value={formData.email}
								class="w-full rounded-lg border border-neutral-300 px-4 py-3 text-sm text-dark placeholder:text-neutral-400 transition-colors focus:border-accent focus:ring-2 focus:ring-accent/20 focus:outline-none"
							/>
						</div>

						<!-- Sujet -->
						<div>
							<label for="subject" class="mb-1.5 block text-sm font-medium text-dark">
								Sujet du projet
							</label>
							<div class="relative">
								<select
									id="subject"
									bind:value={formData.subject}
									class="w-full appearance-none rounded-lg border border-neutral-300 bg-white px-4 py-3 pr-10 text-sm text-dark transition-colors focus:border-accent focus:ring-2 focus:ring-accent/20 focus:outline-none"
								>
									<option value="" disabled>Sélectionnez un type de projet...</option>
									{#each subjects as s}
										<option value={s}>{s}</option>
									{/each}
								</select>
								<svg class="pointer-events-none absolute top-3.5 right-3 h-5 w-5 text-neutral-400" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
									<path stroke-linecap="round" stroke-linejoin="round" d="M19 9l-7 7-7-7" />
								</svg>
							</div>
						</div>

						<!-- Message -->
						<div>
							<label for="message" class="mb-1.5 block text-sm font-medium text-dark">
								Votre message <span class="text-red-500">*</span>
							</label>
							<textarea
								id="message"
								required
								rows="5"
								placeholder="Décrivez votre projet ou vos questions ici..."
								bind:value={formData.message}
								class="w-full resize-y rounded-lg border border-neutral-300 px-4 py-3 text-sm text-dark placeholder:text-neutral-400 transition-colors focus:border-accent focus:ring-2 focus:ring-accent/20 focus:outline-none"
							></textarea>
						</div>

						<!-- Erreur -->
						{#if errorMsg}
							<div class="flex items-center gap-3 rounded-xl border border-red-200 bg-red-50 px-5 py-4">
								<svg class="h-5 w-5 shrink-0 text-red-500" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
									<path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m9-.75a9 9 0 11-18 0 9 9 0 0118 0zm-9 3.75h.008v.008H12v-.008z" />
								</svg>
								<p class="text-sm text-red-700">{errorMsg}</p>
							</div>
						{/if}

						<!-- Submit -->
						<button
							type="submit"
							disabled={submitting}
							class="flex w-full items-center justify-center gap-2.5 rounded-full bg-dark px-8 py-3.5 text-base font-semibold text-white shadow-lg transition-all hover:bg-dark-light hover:shadow-xl disabled:cursor-not-allowed disabled:opacity-60"
						>
							{#if submitting}
								<svg class="h-5 w-5 animate-spin" fill="none" viewBox="0 0 24 24">
									<circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
									<path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
								</svg>
								Envoi en cours…
							{:else}
								Envoyer la demande
								<svg class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
									<path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3" />
								</svg>
							{/if}
						</button>
					</form>
				</div>
			{/if}
		</div>
	</section>
</main>

<Footer />
