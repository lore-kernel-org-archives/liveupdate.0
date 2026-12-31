Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738697;
	b=tQ2FAf3rcftcgmBXuWAlYMjlsVQBeQNK+ERTSrki4RCIWECKyW4Ztf54flC85NQLCYQX
	 MzQXpN4e4nlUR8U9Qi0zgZZEBIpB/FH4ma1F0XcL/6X+mX+B4D4GEtt41MJBZKuOQRRKE
	 8hIFk3S/qyOqawXNvvsRkwZWVc2FEF/KvZ/CChy4LGbfOfe+/S4xX1sITFcj3m0JUJH4G
	 QStXcD/FLcLyITj2r2aymm8eSbNiftE/+yGX4jNQ1d015Dnt7SVdhEoP6j0QJLyKvAxDu
	 fb/l+LcFLNT/IjNWoF6Kk4CKTPLGSpuo9RL7rbdckW6RJLDZ5C5L2totvV3UA3zcdNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n1I3pfJuAYo74gi6tpdzlkGx6PjoVUQf3/ibFoH1xFk=;
	b=QdZ6aNpVd5EvgrK9T56IjlLOM56vD3TpGFurAkNppp0vt8Uy9XxPzzWiyb37AupfuDxh
	 ypw28iXZ40W72KvfgNYFkx/bBGDYknQ0zAUBgmpb1SuDc2GQyZYYvjM+EfoKZGfboponG
	 zVbRMpT4+aCSW3r7sYgogHKH25St7iHWsMAiyvhYHXhU0Bx/BlLMoWtjTRewBbBrBcXNN
	 TtH6QiKxEGra77uGbEenBPb9DCL2OtWSVAtkdXebFXeNGJepOoYhoqv5UORnbthI74SMj
	 1MnjMTWjRYsIVbW5iRHrxJAQNz4ZJePe+7aO6YkoRy1GBw/zkADs60dSYT3dyfH1juQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/cgvu9O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F59606A31F
	for <liveupdate@lists.linux.dev>; Thu, 31 Dec 2026 17:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/cgvu9O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AFC51F000C4;
	Thu, 31 Dec 2026 17:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738696;
	bh=n1I3pfJuAYo74gi6tpdzlkGx6PjoVUQf3/ibFoH1xFk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y/cgvu9Od9xq58RUGddhJ3rovti8HCLjRc7esLYh/Css0adYZHCOFqAbFnU8ocKa7
	 wLNndZkgXPzdWiFDYJG8P+HZGxJeJjL2oiVwvMLi68RqwiRKAGZvwjAkN8xPwj02ik
	 zU0BhYPlz5b+C3VojB43i8pIPOBGQTLwZSf5Y634oo8os+l7GdoZ1xGBidoRfWP97o
	 HmbSDUnIyTZklnNbuiSKo3eSwRawJN66CUh6nayR5DvEDx43s4cEPEQEYwqW8lCmQq
	 +up3c6XtmM6qAwm1CiAz/c22QESXbFKA8ya5ntc/sO39xQ16IRGN44oBgiiSiWREaA
	 l+9V0LMBo+bvQ==
Message-ID: <sashiko-outbox-294139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] kho: fix vmalloc restore and harden early boot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, mingo@redhat.com, pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org
Cc: akpm@linux-foundation.org, graf@amazon.com, hpa@zytor.com, liveupdate@lists.linux.dev
In-Reply-To: <20261230173756.3150552-1-tatashin@kernel.org>
References: <20261230173756.3150552-1-tatashin@kernel.org>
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
Date: Thu, 31 Dec 2026 17:38:15 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("x86/boot: validate kho bootmem before choosing a KAS..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230173756.3150=
552-1-tatashin@kernel.org
