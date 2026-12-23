Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041097;
	b=wYOJJdjPAlWhM1rnSjX44AAMnrsnu/8L2PANeiNqNUQp7VxIxB67tifyqf/izjUgyGTS
	 ZxBh15k9ZrXZv5GAu4ziZ+/CrJBBZQSieKTh/fPb9vGSE01LmAFPlMJhmiXaYXA/oK5M8
	 MLA1kkbUOq1h7OT/N/W0IlMSBN/4/ECCnwhz3s6LU/2Z5/1Rvp1ELGS4O5c+rY0LVcotg
	 x4LKbAPgPkLYqXvRTaWEIJNLMZzgPkOBjxHVHCfaHSBvDU6Si5QO5EHlq3bSdHYilne+g
	 uPkM5gjpL53QDa26XaW7hAa+iQRb06bWwSKzyh4VERo6DeSotqpKyESAOZRl6xa7rHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RkiFotQeFr3hM3RDj2mvfvM3Wcc9WUlCf6Szd+/NdNk=;
	b=SHPL4K1JR0DXN8ffInCB1l4yxKr8g1vIHqzl7qO85SdCl3bVUdifKAMt/X2NfSPgGAwG
	 wxfK5+6bm+OIlWdv2xeRz7pgiIQcKWZTRZN1M37UII06MORBVCG0cfKO/gSLQJrPACBtx
	 UnOSynNLon4LBbt8X5yuJe84G++nWwxTQ1oZQOwQf+P9uyoStgQ6C/J11c4BTQjaV6zXO
	 uiRNmD6brNtz7zdE/11LFLAU87ms835LkwklfAKCY4YaCJ2PGRa8lPWtLHquAH2JYCdGi
	 LF9ibhfVK2W9qnNsqwHHDH6LnxVAw2+/RKgOIVA5UgkLR8Cy5bjhYhCxIotJ6kgVSpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c14rUqax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F31606A31A
	for <liveupdate@lists.linux.dev>; Wed, 23 Dec 2026 15:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c14rUqax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 606491F000D9;
	Wed, 23 Dec 2026 15:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041097;
	bh=RkiFotQeFr3hM3RDj2mvfvM3Wcc9WUlCf6Szd+/NdNk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c14rUqaxwvQrj4T5bZMAEEYIIZh6nrRjqkqi6pAm1LHf7tOB6rccQg2n63yG1DyfD
	 0R7K19aBbR3KijE+l3kkzix8yx0A/T7RIa47f5yu5wO9enFJuOnEM3+pLO7YWMayWL
	 FQazGDDT4qn1QhM6u/PVYeaUORWSSkJCftcqYQhe3bHPtQ612o4ZeC9Sw1bY5nsXNZ
	 4vud8ttvi9zu1hc6t1ETKhbTeq8w6UI3cdSdi8yPu1dyjLRu7nb3G9zPc9H2rl/amd
	 1jaJIgogCTe54JIKywsEjTNlqe9ji/6S0s4ThzHk7hIvZqJqbTjlbI5wvad01HYb/a
	 9bwsdwh0efP+Q==
Message-ID: <sashiko-outbox-286352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] docs: ioctl: update the liveupdate ioctl range and
 contact
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, corbet@lwn.net, liveupdate@lists.linux.dev, pratyush@kernel.org, rppt@kernel.org
Cc: rdunlap@infradead.org, skhan@linuxfoundation.org
In-Reply-To: <20261223154857.2321076-1-tatashin@kernel.org>
References: <20261223154857.2321076-1-tatashin@kernel.org>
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
Date: Wed, 23 Dec 2026 15:51:36 +0000

> The ioctl registry lists only 0x00-0x0f for liveupdate, but session
> file descriptors use the same type (0xba) with commands starting at
> 0x40. Extend the existing range through 0x4f to cover both interfaces.
>=20
> List the Live Update Group and its mailing list as the contact instead
> of an individual maintainer.
>=20
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223154857.2321=
076-1-tatashin@kernel.org?part=3D1
