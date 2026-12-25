Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164361;
	b=dRtyhq72h5SJQ9c9WArC5Zcr0CWsANEueHWL9rnp1ekogviaXfG9XIxXSOy/5AkPFIqh
	 SQriHW5QYyWR8I45c8U4LnTyVOKP44xdLc459HHvxWFi2DsG48gHV7ZXuQcuV1GnpOjk2
	 Wb+kll29NCUAa5IJuFnlZK+xfbR1wMEYJRfwvvT4CvvaaYG15ZaztGEDahHjbNXyoosF2
	 VUcXk1Uhoe0iEsf+p77+Xp//vlYu8PGJPYmnhmB/pQXPqaD0p1a2Dcn8HQV2bWZL/xHqO
	 bxPwTdkLfc2Z1SyqkYd2sN2nFwupM6wn4fKszNTtIhJ1S07ErewrT5kmSKTNmLYOJZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dvdz4vjPLu/JaFMGVKkWZt7D/Mzn4kIMGwuouha0h1I=;
	b=HcPMlE1Rf2mW5kvcklDUtHTyOnJ/POqePsLPmXCnOvt2JUCPovu9RwbBcTF1YTZ77o5L
	 dugWpGLhVV2wz3jbF+wEu0W8Tv44MT5dyHA1Tnx+iSSbuQEI3Q9BbDevo0J2pJsIvItGs
	 +9gLx1hddmudpwFQX4PHZEI1gmJ4ERhdwpC8zJpq9NijNLQ2rapLOzpyWEB2WECTrAN6W
	 5qEZTS8P2AH00/opAiD8qlPYLyEoBy4vQ/emwke+D3OpJ+hzl+9rSr3E21q1znAwp506P
	 vIdjzp7jwI3vpyorlSr60In+YTi2pTc7gWD55O7Uw5mG3+bXwfsrpU9J6FK1y8vnlvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehpXgvtt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B724606A31A;
	Fri, 25 Dec 2026 02:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehpXgvtt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2721F000DD;
	Fri, 25 Dec 2026 02:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164361;
	bh=Dvdz4vjPLu/JaFMGVKkWZt7D/Mzn4kIMGwuouha0h1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ehpXgvttk1cfuS3gFY9b/t5xEm1B4iivjuCibORdczzpJLxeW3OaIM2EoHjrEak7U
	 mwVN00c3kxNcSzbKPosk1nqKe4lAhC5lCWHNqCryGuiv8s6e9Ca2Ri9tSvT7tSeHNY
	 eDZQ0srkzwxOJ8zx9NiZXuY/E56MUZoPAaoYUvMEYaeCCNjJtCxC7y8YSYFFXi/RQS
	 w/USvnech8E1BOMD2nNzyQcMb3PpkMTtEe8Da8HQvhEWdmMtsnpRvsLINFtFlEE2lC
	 Xc+a0cRiQFWPXsUCE2yvRA74mrVUq14nVgAZx/GfqZ2VW+RQmWtZ1qcfz9IG/KP0L7
	 64gnhaLdu/DhQ==
Message-ID: <sashiko-outbox-287844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261224222938.811248-2-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-2-tatashin@kernel.org>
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
Date: Fri, 25 Dec 2026 02:06:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kho: missing Fixes trailers for commits introducing unaligned
  FDT loads
--

commit 37d6328e89c44f0893ebfda84c495dfc2d54e586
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

[Severity: Low]
This fixes unaligned 64-bit FDT property loads in kho_retrieve_subtree()
and kho_remove_subtree().  Should it include Fixes tags for the commits
that introduced those dereferences?

  Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
  Fixes: 8e068a286aef ("kho: update FDT dynamically for subtree addition/re=
moval")
  Fixes: 85e41392820f ("kho: persist blob size in KHO FDT")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224222938.8112=
48-1-tatashin@kernel.org?part=3D1
