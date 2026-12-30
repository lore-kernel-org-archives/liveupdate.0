Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643134;
	b=cELMeZrt9VeJhyq/WmPru2tXaRmGI9EIsHvHZAhRTk/ypZwlkgRLuhlv0WM6wqKLZQUm
	 JJ4oK0xm45JJa4H+FOb1nrXRBbthcEj8Lq1eZJRxbVyyIyXFoeGNsiF8SU5tkYZgV0/Lk
	 gGkQMXPDUwuXvZSmWXnNhUd5dBvGunTAmer71iXhtgTqCFIF86ROpTCL0axuk9ZjPNf9D
	 Zom4jJodhCv9kaRWW6VRdzBvYdjZ4XSDpFXVodmAQ+5AdgJ3IMombzMAyZX4Ue7CcffJd
	 E0sI3fhoJ2kWWVSLKUPC2FYZxTIOEVWjVW16kt2prX4e8A79sssC3ke0UTvByP7yIUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t180oPWXgqALC3JceXpRwxH/tu97U/DX0k3LhmeORW8=;
	b=OuPb5Xco6R56wTCNPLvLfHOwoI4Iebcw1yADx6ZJvtl6QPBlYpj7r7ASyuUO9CR5mu0A
	 jBKE99dQIWYiQlCzYXB5BVuR7mJDNiZE3Ay6PNVVWMIRKc/54MX+UqZQ/AK6av9iDgrQl
	 w/4swg5eeOThHs2mTz6JwwZ9L7kKAdnu64Qb7sypoimzD2Nqm8/rB8uhT9XPYHFVSR0/m
	 PLY6itUpVHY1ynDkwNJ89KjVbISMqjDU8vLU+Z8msgMWMONbJFsDlUWTzuLCyVpAWAcpn
	 9YLyXPDE1ICek1lndtnh1tSnaeE01JVHtetx9ukTU20c8oByp6Y0783eDiB4NMOt4Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wyxber+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FA6606A31F;
	Wed, 30 Dec 2026 15:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wyxber+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78821F000DA;
	Wed, 30 Dec 2026 15:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643134;
	bh=t180oPWXgqALC3JceXpRwxH/tu97U/DX0k3LhmeORW8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wyxber+kO4hSaB0rDAezQf5ijXraKpbXaK632qAw98FBDlYjv9i/nyTlsUQKtQKff
	 7gZYAIaRQTQiAZ6XCL5/KMEeB9ZsqVOgQEtEmcDS3pvQ4QnPF9SrI5CLX61ZiLEPYp
	 VPUFgBOV1DDiL0E+5ehsKdItBADes/aEoRpo8vMeiB2e5yvYp4/hwq1Z7HmrKhSls8
	 O8t6HxRQDVX44jp2s/bKXP73plwE9kgEuw0zwcYiwpn5U2agRtfo/VcamOE4/Yy5Qj
	 LkcS9MiI0umHg4lOw0fqmIcLYJECKI+hndnLLJCh+GAibxXJTlz6hOaqI0A+ApuzBw
	 NgGUPacqJbwRA==
Message-ID: <sashiko-outbox-292966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] kho: bump the compatible string for the bootmem
 rename
Reply-To: sashiko-reviews@lists.linux.dev
To: "Seke Kazuru" <kazuruuni@gmail.com>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <tatashin@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Rob Herring" <robh@kernel.org>, "Saravana Kannan" <saravanak@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, liveupdate@lists.linux.dev, devicetree@vger.kernel.org, linux-mm@kvack.org, "Chen
 Pei" <cp0613@linux.alibaba.com>, conor+dt@kernel.org
In-Reply-To: <20261229150506.1644-2-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
 <20261229150506.1644-2-kazuruuni@gmail.com>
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
Date: Wed, 30 Dec 2026 15:05:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] kho: bumping KHO_FDT_COMPATIBLE to kho-v5 breaks v7.4 and x86
  handovers
--

commit 1f27673393b9f75ea6e781d9cb78bd71876ac9f0
Author: Seke Kazuru <kazuruuni@gmail.com>

kho: bump the compatible string for the bootmem rename

This commit bumps KHO_FDT_COMPATIBLE from "kho-v4" to "kho-v5" and updates
the outdated "kho-v3" comments in include/linux/kho/abi/kexec_handover.h.

> diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/a=
bi/kexec_handover.h
> index 2f4fb9c639421..6f12f5037ea5d 100644
> --- a/include/linux/kho/abi/kexec_handover.h
> +++ b/include/linux/kho/abi/kexec_handover.h
[ ... ]
> @@ -90,7 +90,7 @@
>   */
> =20
>  /* The compatible string for the KHO FDT root node. */
> -#define KHO_FDT_COMPATIBLE "kho-v4"
> +#define KHO_FDT_COMPATIBLE "kho-v5"
> =20
>  /* The FDT property for the preserved memory map. */
>  #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"

[Severity: High]
Does bumping KHO_FDT_COMPATIBLE to "kho-v5" break kexec handovers between
v7.4 and v7.5 on all architectures, as well as v7.3 and v7.5 on x86_64?

v7.4 already shipped with commit 8ebd2eb87f50 ("kho: rename KHO scratch to
KHO bootmem") using "kho-v4", and the KHO FDT layout did not change.
kho_populate() requires an exact match from fdt_node_check_compatible(), so
v7.5 rejects valid "kho-v4" FDTs from v7.4 (and vice versa) and skips KHO.

On x86_64, metadata is passed via SETUP_KEXEC_KHO (struct kho_data), whose
binary layout was unchanged by 8ebd2eb87f50 ("kho: rename KHO scratch to
KHO bootmem"), so v7.3 <-> v7.5 handovers are also broken by this bump.
Backporting this via the Fixes tag would similarly break v7.4.0 <-> v7.4.y.

On Device Tree platforms, early_init_dt_check_kho() in drivers/of/fdt.c
returns early before kho_populate() when "linux,kho-bootmem" (or
"linux,kho-scratch" on v7.3) is absent, so KHO_FDT_COMPATIBLE is never
checked on direct v7.3 <-> v7.5 handovers anyway.

Keeping KHO_FDT_COMPATIBLE at "kho-v4" preserves wire-compatible handovers,
while the stale "kho-v3" comments left by commit 0349ff288705 ("kho: add
support for linked-block serialization") can simply be updated to "kho-v4".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229150506.1644=
-1-kazuruuni@gmail.com?part=3D1
