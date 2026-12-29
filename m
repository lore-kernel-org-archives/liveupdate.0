Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571171;
	b=hpq18ut1nswx2N1+3c6+t/A29g35zIGsGo7ycG8m/36AZdADrW3PXEDsDFXkqvn9pe1H
	 KZTVlVdG61mRcp+IZjyk2Tn7Jdr63DXPBUjHVUn+lGCzQpRIpOnCfcJLXZIfh2iM0O1ft
	 7y5+Cs1FGrJBtdxh/aGytlc/rt4M4jN/QqM33f42wi5n6/OBfHlpH7Z4NWIAzQZpMbuut
	 2rECPEIBuQ2xdHS3cs/pAIjtKVrQg5n5x+PjbXwp9lb35kjkJ1MHIrpeQuq38dYht+jlv
	 djAIEtfHVf5daHTVc++WPUFuieELb3/DAelzraiDP60/xVfSxcbByc0EkjPa66Cp5ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571171;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PMrH/l3YnfQlxuyPzobZWsI9tiX2XUPDCBj8wlc+OI8=;
	b=SLByz402XpZZ3+fILMByy0nab5BzaZSFjsGiVQSDlKqKitm4GGhMZxkDCPkpC9MHEKBC
	 aQQVR3Y+hXBE6nh002n9SIPFz1BtN7kCT2sejim0TSOOghwHN2Maln3Nt8257y4thqpFs
	 lVah9GakrqTWRDT6XpakAGidKmS8+SWD30RLOkSzWxomqgCKeKB8R0G/PSXYptEmMO+vW
	 7XPrlPMnycyMBFVC1bB5D6iJ7omaixEipN2cqA9QT+e804DLndMu+DfRTS8GywbONPfur
	 VyazDjUYP0wt7xfgNrTbWLlzG0tqa9YBI0HA6Z93YByIbK3HDZsOp8gNOyjfDPYJbAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHSRN6sL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9381606A31F
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 19:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHSRN6sL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3DA1F000D9;
	Tue, 29 Dec 2026 19:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571171;
	bh=PMrH/l3YnfQlxuyPzobZWsI9tiX2XUPDCBj8wlc+OI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VHSRN6sLl0KYGSwgD+pO3Cnoi1wBOuEsxxoD1jhED8PxeviSsw7mjoCJ8YfVv1YM7
	 fydr+x2GDKL1W2+rmLN8Ba9QdoCDOrI3UJzJ5vCb87/KGtCfJBhBaMAHIchPVE/tgG
	 8+kB8rp50VPvSuWCAUoE7DQ03B4xIcuvTF05w/FOGT2qOvZ+XjA6j27mbGs/zIdAQL
	 k/LWEROyubTFOTv+6IVFQCD/u/fHGPx7e/+0rcXm2p4A/gcGBfH1Kf2bMNRvGYDcy3
	 QBt1ARM/uJQg/eX9hYQgOzaCikvi/yVXec/yYqXckSROqW4BxFevWpBwoH/LPJ5cs6
	 vx1+7js2hWE6A==
Message-ID: <sashiko-outbox-291971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/8] kho, liveupdate: KHO/LUO observability
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <tatashin@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Baoquan He" <baoquan.he@linux.dev>, "Rob
 Herring" <robh@kernel.org>, "Saravana Kannan" <saravanak@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, kernel-team@meta.com, "Breno
 Leitao" <leitao@debian.org>
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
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
Date: Tue, 29 Dec 2026 19:06:10 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1-4 and 6-8: no issues found.
- Patch 5 ("kho: expose handover status in sysfs"): 1 potential issue (1
  Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798561164.gi=
t.chris@chrisdown.name
