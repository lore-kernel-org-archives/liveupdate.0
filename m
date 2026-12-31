Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743237;
	b=2AxQ+jQRYN2CEcUDXXjLgiVWN6B+HU8q9Vi2FLZ3VzlBo3zWiMnB4i6kAPZ8RRrUevH2
	 gUFwmkNh2zex+scuJLtnNirCGJzj/5rgd7DLW4ExWTpD8wauKF+k8vaiFYGORVtZdhdo9
	 lk4gCCKrMe6u4C57rwFgrBRRO74hTkmH+Nfd7QUxBIu6/rcKpM32xJvuvtbr0gp4APVxE
	 +hO1VbSxbCdF6uIz6p5CodKE/5lkJqpamzMK8rUurFdpj5A8wU33pWfxYkJ49kgsRkfQY
	 MPgR2edbNxsp3ETGJMmJJ+Gp0H11V3wVBXT9VqW4a9iax7pmPt15A/yeGVUjiwASyrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tZVEWSjyD1JMiJcl4ZOXmuo/dTdK2K5Ot7mFj9C8TRU=;
	b=xb+CHMhg1IbAtwou3DqbmoyQ3OxrMFU23E1DS87TyNj3qc04AaIKIkFNKoq4NM+cy3/2
	 lG7etBxTv7d/eevfz5fLIAKuZdgz2QMxPQs3yChH27yIcN5U+P1fXdf2cNz+so9oFygzS
	 MAxApx2m9YvrgWb6UZVC0mYbfjZ56KMJcm9RCZpgCl+LyBeTKk5T+hPOzf9ftBkk9z5eg
	 AY8s8cdyN/FpwebP+SDux8lO+3tLtkEc8KV3omiIIYa8AwcRx3iuV9igtB9GJ6tCVsLRh
	 9rLNFqLAS03Q0dTeCuMPHHzkx8hWUIGjghX15lFvpqTwGDmM3nf8A9CkjWPaoxi7vDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuO0E6nz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8684A606A31F;
	Thu, 31 Dec 2026 18:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuO0E6nz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFB2B1F000CA;
	Thu, 31 Dec 2026 18:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743237;
	bh=tZVEWSjyD1JMiJcl4ZOXmuo/dTdK2K5Ot7mFj9C8TRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TuO0E6nzZ5PcKANdrmg/c0zDefyPtp/OHeY1B0BCN1TK+KGL8TDFBEz1neA6gt3+J
	 1GzJMnPMubb+5MDcl4SVGdenIATPqIV2iUBgflSJL04sc/1xufHmxXtmYXD8VfWCM6
	 7AF/qgjf0gynUEbPDa7A6gTj9UibJBThf5hgZbW+3MO+mb60ws76GZB9T6Ofd0PNVo
	 ppc6BUEje5gHuzWbFKUTcur4vETHpmlYCQCNyyGqTC5lb99SnDH+51yXP287sZ0g0n
	 U10gxI6u2OcfJKX5Vuv/Wz8KkQHX7S3nu9wMIXdzV+jIeVyYjrZQd4/JuDNOlkv4q9
	 ku13H1NOOEYXg==
Message-ID: <sashiko-outbox-294161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] of: kexec: remove stale kho properties even
 without kho support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261230185325.3308678-4-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-4-tatashin@kernel.org>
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
Date: Thu, 31 Dec 2026 18:53:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] of: kexec: missing Fixes trailer for commit 274cdcb1c004 in
  kho_add_chosen()
--

commit 0fdd47877b669da6baf8a87443b007132fbd77d5
Author: Pasha Tatashin <tatashin@kernel.org>

> of: kexec: remove stale kho properties even without kho support
>
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
>
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This looks like a bug fix for kho_add_chosen(), which was introduced with
the #ifdef CONFIG_KEXEC_HANDOVER guard around the fdt_delprop() calls.
Should this include:

  Fixes: 274cdcb1c004 ("arm64: add KHO support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185325.3308=
678-1-tatashin@kernel.org?part=3D3
