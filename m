Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743235;
	b=cM13u+52yGQMpiQlJNSpqzEfE8Gi8hHjDyZWfLB0AW7bVEag5XzE1O6kqlHmS3eSpyq9
	 bhTs+C69D/xLlVouxBsrrw7/Et2zqwkrbBLYuJB2gbRAj0YG5KpBGE+HyE3sf+oVpZz8U
	 tp90o/u8BATL83qR3QeyCpZl8I+7m7UwWk0y47JYfEENHlswPOPyiKQoX/wRW4GC8SQRG
	 LZTGFhPPEu5s7m0h7Ct6cac3DBcb8ZcaU0tsrEybLIhRr3lwnYCxJTSuAEVLf6dLgtGVV
	 PLBuLaOzdAv2Hxhs8FDAeHSruFjKYwfUDGv9Cfoj/l54czBmYYNAeb9qUav+PDUoVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ce3o1/SoqsNYVPP/8ynWpkcFrEvrIZAsermekGaKs4c=;
	b=tmSEeuaQFIcyoPYIB1b3PzzcdfxULwhsAKT2xA5KXLE+brjBUaaX4ydhB3VPi8tMcK1X
	 XNQbC9hLYyrFDVHYYET0mNFp3bBewVkLRMP+qPNPRwcES2GTbe+ANt8zmIKbDwgWJUaRk
	 3w5406IA4uZxVSN7DLr3HllOmCfoFJfIlcIxPQ7KPw1P86q8ZFy36+RcP9CGmXS8/KZIM
	 j+3o1SDj16rLy9m26k4Ajuo4FoFBt1gaXxfOzhdaDb+niej9P7MbQuMdUzXdlNiCqidty
	 kH8i64c96JS5nmlcPMF22nFdDhGwih+6Rjfz2zJ19l1hWcdN5dIV2hwmvgRhtCdLaYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BD8kYWy+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CB4606A31F;
	Thu, 31 Dec 2026 18:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BD8kYWy+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D2B1F000D0;
	Thu, 31 Dec 2026 18:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743235;
	bh=ce3o1/SoqsNYVPP/8ynWpkcFrEvrIZAsermekGaKs4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BD8kYWy+eZxumkjK9pjXZkmmeHz28woS/WWQDOrbKJzedFCKvA+OUtQOETv57rBRp
	 o2XToWCB1VYiaCzMWd0HFd2BIHe6yaV9m8Nd3c3lAPPV/aXukl30rue2xLDoyTUWCu
	 DhIvTxYXXIYcVePP8eOdVaXeQ8v4DZuBYLcp8VwhHVv4JSJ2fHmmJTKeViKmsOOITG
	 s6dKF3iX8SGUvoDpi56KYOaqQtIyOImlHnkydPMfkhbZp/w95ZElBbs/9ER4C2wi8U
	 4Au1NdVI9nZpQoBhsuKGeY0CIkZFnHSKviRheUADdhwulig50gpxcNa97Ab3AVYGHH
	 e/VMCj2d7q8Sg==
Message-ID: <sashiko-outbox-294159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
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
Date: Thu, 31 Dec 2026 18:53:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kho: missing Fixes trailers for misaligned FDT load fixes
--

commit 586efd3057c44737fa66daa159b54d896596b1e8
Author: Pasha Tatashin <tatashin@kernel.org>

> kho: read 64-bit subtree properties with get_unaligned()
>
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
>
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=3Dy reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
>
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes misaligned 64-bit loads in kho_retrieve_subtree() and
kho_remove_subtree().  Should this include the corresponding Fixes tags?

  Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
  Fixes: 8e068a286aef ("kho: update FDT dynamically for subtree addition/re=
moval")
  Fixes: 85e41392820f ("kho: persist blob size in KHO FDT")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185325.3308=
678-1-tatashin@kernel.org?part=3D1
