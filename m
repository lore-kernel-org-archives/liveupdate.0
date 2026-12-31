Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738696;
	b=U33+B2BS7JJzmHocbxJeNrpN2iDPnFMyGRHLGee3ZM9z7+ZEqSUpdHYoYCEfNhNMTd+A
	 6QQyk8iCGZSBtYI8eraM0D6Tb2EpauNd8RGDNZkPLH2dz282y4JiL03oJCok9a8tZ/o2l
	 X+iflSV0dEai/tcsStygW+pyBK8BEsaXfhArmJfwOz76Die5H5tWuoGGj5ItqiEXaykCS
	 /r1Q7WYIyQZ5B+t0PZOxer9O5DIknBgQFfuDOKAkLGikZsYXzlrxsDqeXm7J+y6o1XbC9
	 Z7V+rW0fC36aFSjUNQRf73xbkcnTjxyyEpM/tS+OaZKLUTj5PPWybIvmtyuxyU92F3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ys0mUj87eKgkkZxo/11sP+em0icu4jXQJ+YicOwHedQ=;
	b=imMWabPSpGSvncyiL8fIyZCnlhMZoAv8OjgK3DfncepdbMbOqNT2JGJ4dnU2wmIvYsvh
	 dodZu+ACNDZb4uaFFAdSgRwMtLkz7vN0csCRPg/kzbD+ILfbSX+nZlZhOgomGeyD24SqX
	 XTB0pNa2KCORibOhyKc0d391vgnDljvErRwbSaWOmJpwZdKEWT59h8/Mwt6xLzkbTusEy
	 gc8yAch9IYfQAldTbP2G5QtFZ+/IcrJHnC5MyuaL/H6z4pGGVENCdc3tlkx9DD/7U43JW
	 Q8GeUTrM7hIDMZrmgcUjXYCG97N8mutN/r2DnLsR1USguy3+G08w2tgscSOQOt5uo6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJuroaQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED330606A31F
	for <liveupdate@lists.linux.dev>; Thu, 31 Dec 2026 17:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJuroaQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91BA1F000CA;
	Thu, 31 Dec 2026 17:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738695;
	bh=Ys0mUj87eKgkkZxo/11sP+em0icu4jXQJ+YicOwHedQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iJuroaQZWwbOKkO5Hh4cy4itX5XSgBJDMKhDQZksImDEIogKQvCNYzhDMe55Zrm3X
	 hdUhGwIqddPc9rmKrTSbTP8bncq3sANicdXCHhm4iFCj84ymBLxJ3vp8RIFjCBhRQ/
	 KzN/0oBL/J+VxKhpKXI6kcz7f5jnQSUPZFKeZEyRn8bUEavdt1o5LMyCF6wr22STS5
	 8e8Pe1nqX9upQ/zJnQoNtfPB+2hCbJ6U5vLiucBel4k+6/EAyhuo1uG29lH4DFpu8g
	 Vh3F2tqrSzDjsyk8Il3dEEhO9nRzxy3P/0TNYmetSZQRkp5CHqGOAb0MTTt/Azlk9u
	 gpEtYx0mUk4Ww==
Message-ID: <sashiko-outbox-294138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] x86/boot: validate kho bootmem before choosing a
 KASLR slot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, mingo@redhat.com, pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org
Cc: akpm@linux-foundation.org, graf@amazon.com, hpa@zytor.com, linux-mm@kvack.org, liveupdate@lists.linux.dev
In-Reply-To: <20261230173756.3150552-5-tatashin@kernel.org>
References: <20261230173756.3150552-1-tatashin@kernel.org>
 <20261230173756.3150552-5-tatashin@kernel.org>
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
Date: Thu, 31 Dec 2026 17:38:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/boot: missing Fixes trailer for process_kho_entries() fix
--

commit 947868ef55242fc2d833733933d1f153c4b1ecd4
Author: Pasha Tatashin <tatashin@kernel.org>

> x86/boot: validate kho bootmem before choosing a KASLR slot
>
> If a kho setup record is present but its bootmem length yields no
> entries, process_kho_entries() treats the handover as absent. Physical
> KASLR then falls back to the EFI or E820 memory map.
>
> Neither map distinguishes kho-preserved pages from ordinary RAM. The
> decompressor could therefore overwrite preserved pages with the kernel
> image before the receiving kernel validates the handover.
>
> This is defensive hardening against silent memory corruption. The
> in-tree kho loader needs usable bootmem to load the kernel, so a
> successful load should never produce an empty bootmem array.
>
> The decompressor reads the array directly from SETUP_KEXEC_KHO,
> before the kernel checks the kho FDT version. Check the setup record
> size and the bootmem array address and length before reading any
> entries. Keep the loaded address if either check fails.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes missing validation and an unsafe EFI/E820 fallback in
process_kho_entries().  Should this include:

  Fixes: a8ebb70447f8 ("x86/boot: make sure KASLR does not step over KHO pr=
eserved memory")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230173756.3150=
552-1-tatashin@kernel.org?part=3D4
