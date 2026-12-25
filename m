Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164363;
	b=mqm4pRAs7hkRwdsZoj+70k4fw3dLxblMV3v7aK0V4TAFH1y+uQpmvRNq1SzzZcFDuQfG
	 NaU8/yEpSYoxAtegIUgBHqTqcaHmCPNqwvJzZQdKSHRXFwCsGH4reZESzZa4jhC/h5VP6
	 PRNDmrIoWLDOszteKQgxDzMRMHcoi8NjXVr/5kgM9WD+0Eg7PbeNsQzQ0Cpe7zHfTTx3/
	 Wy2NtTAqxYar31nlDEsxb3t883tfHA9Yw6xzEeJq4M1D044n14PViBA/OuQwGl+GCeyKk
	 T4zqt48eJuzVxYtXp9FCqFz3ybKOsUbXMQ63iMR6alOhIVRE2RIc7oKgWVwMYWS6Brg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=96L0xE/5S7aSt520sKoh46PbfERSPukC6TwoZK/oanU=;
	b=WPmJuO7Kl+Y9O0497v6Vm95ULH7IOsA9TBwdsb7d5SgHJwCGwavFBReldkcXTtOBhl1q
	 prczkwu0hcqmaVKOtGbpF32NdRRRlJoYUKHzfh/uXE00NxYFHK3A69oBQtyKEOEFzkyi7
	 mgbynYh7PB5ZI7eIB+9JaBkT/Dg6KSkULEVI5R5UPmf1ZMy3uyhMPIl+r/bVfRGpSHtQi
	 ygelOnrMbyzusuk1y2+2XZ9h5r6lwB3lmZHIeonhUlIFzYdbhvNM+LLgh2lA11RGFvTfD
	 y/lnwJGeaSmi2UsggQzz6WxgI7JB6azkmfb9BwdyzfuqN34pnufj2BM02dYFqJY+xAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZnysz9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21F6606A31A;
	Fri, 25 Dec 2026 02:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZnysz9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02441F000DB;
	Fri, 25 Dec 2026 02:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164363;
	bh=96L0xE/5S7aSt520sKoh46PbfERSPukC6TwoZK/oanU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CZnysz9rmZbEWTqAXxP3mxMxTTDybIYlOJcUXGAyxsQYPTFfQkCRD5jM3ZxovpPhG
	 Ik25NIDdE+O8PB/2RIF13mPenWEHsR++i+zzXEfmcW6zSDYtQkCVPkU365zVIkmTsP
	 yX+L7BaphIQ+0bJpMD5jrwUMHq4l8hv1FA/UvAzf8sXgpZFq78eIf1t7rmNSdsB/vK
	 9qJPtZLlc4ofOwo8Kogly92i14+G0/Hv1QiEk6oq9JDNv9+gfgOkoB5vSeqrHObgU5
	 NGhshX8Le6O8fbhQDTrP7rPd2tJLUsuAhqOsnQP9SbeWK0kzoqofVgapLZn+lG4ZGm
	 hLTEvigP1wDcg==
Message-ID: <sashiko-outbox-287846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/3] of: kexec: remove stale kho properties even
 without kho support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261224222938.811248-4-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-4-tatashin@kernel.org>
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
Date: Fri, 25 Dec 2026 02:06:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] of: kexec: missing Fixes trailer for commit 274cdcb1c004 in
  kho_add_chosen()
--

commit 2596e94217a7389e8b307f90f3772c7b48d2baf0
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

[Severity: Low]
This fixes a bug in kho_add_chosen(), which was introduced with the
#ifdef wrapping the fdt_delprop() calls.  Should this include:

  Fixes: 274cdcb1c004 ("arm64: add KHO support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224222938.8112=
48-1-tatashin@kernel.org?part=3D3
