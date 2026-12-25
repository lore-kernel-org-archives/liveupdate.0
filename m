Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164362;
	b=hQiNoVn1AysJLqTuSMoep68PhOURUsVITG7u1fDwfYqFduJZXfhrUsULRyUF2NLy1gHC
	 ByfOPH5ycXeRJhCYSPaeObBk0BW906o0TtSHrCZmWcy+1FS392BmXE1gPh0JkaHycrS+U
	 N5SwFlqCSZwMUHEljgXCCWdesTkfhYW8zO/VcQjHJD39MHHEcZZsrkXWfZ9vgRNK1Q0Zd
	 2Uxtr6PYtTRE37IFV/f5mU1qzHuvjMEVCeauBXPIl4aGwcRUgpZvu+1gYHyyMu8eMBsm4
	 QCWXh+k/iepZrezM76GmEp7sn0QKMrbYqIkmX44ZOQzspGcy88VjfFzsDfJq4r5qUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lQZiussDREt/WARAWRaI6jYHe1D1IO4qFEMjGCXxa6M=;
	b=LSNJYoGaQYGlm4dBLGYbSEOK0PheqkwIbuODNCILqwTrJP3uJb5IzpeQn6cT6tlVo6UR
	 /127T1eebwasn/ybskSR0J4FlSVfXPHfStXaXMEAuEOB5s8opebEn6GGZLjgIzaRMpryh
	 ekQTTrLTvzXeUqG7Q24UmFSL97binlCaksvWT0BXfbGl7KOq/HRw6RKmldxkVmCy2IHuI
	 PtU6UR2j0EJX06b5hyL6NlTg6Y8PG233Fqa4VVRiaNkRlrudKs2vyWX1dNuTB/K1T5lq5
	 MLE1zTdVisbHoDnw16cFL1rcO4noqY8M32ccIll6wfK/1+5sNJXRbeZek1BlML46O6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9rOJnI9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2942606A31A;
	Fri, 25 Dec 2026 02:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9rOJnI9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78491F000D9;
	Fri, 25 Dec 2026 02:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164362;
	bh=lQZiussDREt/WARAWRaI6jYHe1D1IO4qFEMjGCXxa6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I9rOJnI9I/acmCZ+xUwF54fTRPE7f7M80LLqG8CJRCS76mQWCNO7ebEwoIIiUW4Hm
	 JrNQOA20zKJBIC4rDjLbjNcDTpaYLNuJv3dT4Bcn2Lr2T/s7DYoLKtrII8MVEz+7Fg
	 3PXIrpzRhgzRjJM9u7FAM2jWb9dw5dhpkLlNDolH+ywWAcZqNftvbhLNcm73/Gi988
	 8korJd/1dWTJk8vei/DhcAJ96SQD0g5+Np+UrOui0mR1n4afmFfMZ02VvyGhQAZWHN
	 FzoKFIrPxjio5Q0TyIREbGuR2ZB8rUnTUj2pqbcUxvDET8P6sd48ZxnJUDOpjR1f2h
	 DkY2FTzpgYp2Q==
Message-ID: <sashiko-outbox-287845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/3] mm/memblock: use get_unaligned() for kho memory
 reservations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261224222938.811248-3-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-3-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 02:06:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/memblock: missing Fixes trailer for reserve_mem_kho_revive()
  bug fix
--

commit 91741e4c39872eeb3c4b835e0eb9f76eff268378
Author: Pasha Tatashin <tatashin@kernel.org>

> mm/memblock: use get_unaligned() for kho memory reservations
>
> reserve_mem_kho_revive() reads the start and size of a reservation
> through phys_addr_t pointers. The two FDT properties are only
> four-byte aligned, even when the reserved memory is page aligned.
>
> With CONFIG_UBSAN_ALIGNMENT=3Dy, a kexec with reserve_mem=3D12M:4096:oops
> reports a misaligned load of start. With reserve_mem=3D4M:4096:log the
> shorter node name changes the layout and the load of size is
> misaligned instead.
>
> Read both values with get_unaligned() after checking the property
> lengths. Use the local copies for validation, diagnostics and
> reservation.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

[Severity: Low]
This fixes misaligned loads introduced when KHO support for reserve_mem
was added in reserve_mem_kho_revive().  Should this include:

  Fixes: f99230780211 ("memblock: add KHO support for reserve_mem")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224222938.8112=
48-1-tatashin@kernel.org?part=3D2
