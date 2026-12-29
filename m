Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556720;
	b=0UnJJTP2hNOU7he/x4OOX73oZNC2WEdCczpzvTzDVUBmVWqZ6Cfn/fSL+F+ACeoez05A
	 sAZqGBRvYerD53w9KVXfiDK9f1bt1fUGPN3Cw/bM98oXMk4b1hkzxXZu8ia32jSV065Sl
	 OBLaVtLjlx2mko7sfLReXKFZdxGbVp8nj3/tASBw2ddUHWrnTiazjfdwZTA95tMIuJS3K
	 dc5/Lgqx75D8VPnXSKyxr/z0MkaUayef2yEDcUnvXCyEkmXIfOnaYvIpCHyf1yW/9kuY1
	 MBB5hYe1rBwTk0zK9s3BUavQUXdHe1UEBVmwWOtLH/O4ogW2RKfnvsVO6fL0oDtnnhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
	b=Nh5OgFOVzrh0DqAMz08r+NMLMN21CPc6AfR0GsiliQ4Rmn0iacpP6axhSW8GXTH7aFOa
	 9vmZeSafRQCoFZoEHWVNDBI3LczZIDQ6MvhUkOB2qV1jafLi9pypU7WenF/xYrLzhij4X
	 LcMw/h1hBVGmQJZNGXwBCcG/ZAYdSyB48VsAbawY7mi/RE9xAGSYMlae0kHlCMlI00lTr
	 Q3j0OiY+deLx4zWPNDiD2qvky65vPzPqCokRaQDQyMTEbnaoOJ/Ue3QnXsTIsoGAjVg5a
	 qvqT9SW6iTBywvBddPL28lt2gqkhJWjJw/RLmHo5w/jqRCK3sq/pZL5MDbZyI8symcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kb983qaY;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F23606A335
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 15:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F23606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kb983qaY
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so54109655e9.2
        for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 07:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556718; x=1799161518; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=Kb983qaYE89Q+1ZwxjtcS9UJAdVj92PHpJ7DMFi6nd/O9Tjn9rOJlcgNu2M2z5ZeQW
         dV39HgB0PUybHFVShXWyjfAd3Rhjb885eQ7nXdzjdOMtZdevpcBmkk+ZWolg+9t8Fpd4
         DpxVL/9LZJHhWfnqtJOqruNJiXNE20L05YtkXhawgir5OQB2rbu4/Xn6d3iVKPDW9ahU
         Zw9Rz7/NKvzGhUtAk7tjyYeo83BeL6mwHJvBP8NRWeZSv+OfkdVOVfeW/1MrksznrEIH
         WjHqbytx4P78pDS7wRk9pbGSWGqPR9+/sGybPsIRt3dEKBPVdIzCtLGHe6PYET62bdeO
         O6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556718; x=1799161518;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=ll5ZMgCXURLUrKo+YyCcZHRDYa1w4jAdxMuWW/6tJDPEJVHaqla+hNX/VqqzHtzfon
         JiYyLhEM0RCw76YDy7RuObzk89Xtq/0WywG7amFDyxnz5CJsO/X9cCpLhQ0mr4BssqEb
         A3Yi3TYK9Vf1/ir98jHmrEQJDmDWFwLPeYOwypBajOgxo9Jst58y+FX0khWKBgfk0+84
         H9ezwS9EtlerZ4f4V6xM54Ri/axe1A2sADxQYdLW5WS5dsEIop2tjmdnEvqHU6EE7Ygd
         lwumiAPrrihtQdSi5dcPJ8lvj3sXa8xP2fe7P3LB/iTiEOOhNK8ubf4CMZD12lq33Ov5
         Ycqw==
X-Forwarded-Encrypted: i=1; AL+hErGKWhjyR56Jacl1oW56UYSk4fY60mox7894yChZW8+wORJgAqJt73tKOfEoUp22prgUOo4XnKpK7BDu@lists.linux.dev
X-Gm-Message-State: AB4q+uGiw1Y1XPB+v33jSzmgJ/nguXJ3DuvrO+zLgSOOqFL7OOLdkLYH
	5ODISLDOOv+EpmOm4eyFX88Jt2zcTHU3jZk+UUaget0pbQjHpHnQhhl/
X-Gm-Gg: AZFdTZdMfu/qbohvIAkQB0PWZBnZHK2dIVxbMxEzjbOvvOZpijIa9DA3zA6jpzUTl4+
	+BUjj3ZCWoG8K3brI1/ZuN9M03UW4EywN6B4xOYW8241gMg+mH6w/xHOtbaKhTRFITmj+ct87It
	O6n7zWtNbLv6PrlayRekt9EWuazVEjiVQZgBM9cprN85LiPgNQ2DsiyyI0H92ZMSKfWnEToopH6
	Vi/u81F7ngGK8AmpxO+eLvvomGg4KGYVly21ZGPo+LkBXouMg3s6gu6AlGDMiBK+UyUrTs2lcPM
	Joqewoh3SpWB9A0v+R9mYaFlN0LyjATJyVKdIj38jfug9ucNOejJ40uv0wTHtY/qzP8n8i/6gtH
	vzJjhaXBHFlyHnE+FX0mIZUyCPSlzZ05x4xDx9tU4sO32fOWA5k/VaOTYXZ7u2jsPpjsnP5Wanz
	lMhRuGkUnBkEaNF8pGTWQeGTqJ5KFLwZ5lpSgYjwBo74Z3Dcy3+dDeTZS75tpmAcylsicwVnndu
	puTo1sjwY9OsA38ew50QyabEFNEBr1u0ixynxpeCBlRu1ZLmpAFnqYd7J+s7Ztcp5BmunebigqP
	I8p4/uDmqeGwpV9SRzYxRDHJIJFEDCyFDP6Suue4c2JpKtJ8Qk9uAUcJxHcImp4qLV6B3Mdzs/z
	A2c2UBVmPH5e3KzR1zvQZyJ2JpCvkCC3uv+xra3Jymx5D/bAWayRUMGZVgl6hah6sRDs1LgeSng
	==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr403181775e9.8.1798556717541;
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 0/2] kho: compatible string and warning for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:03 +0200
Message-ID: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

v1 restored the old property name. Mike pointed out that the rename
should have changed the compatible string, so v2 does that and keeps
the new name.

Patch 1 changes KHO_FDT_COMPATIBLE to "kho-v5".
Patch 2 prints a warning when linux,kho-fdt is present without
linux,kho-bootmem. On arm64 that case returns before the compatible
string is checked.

v7.4 was released with "kho-v4". With patch 1, a live update between
v7.4 and a patched kernel is refused in both directions, although the
two use the same property name. The same is true on x86 between v7.3
and a patched kernel, which works today.

Tested on v7.4 with the liveupdate selftest luo_kexec_simple, on QEMU
arm64 (virt, TCG) and x86_64 (KVM), three runs each:

  arm64   v7.4 + v2 -> v7.4 + v2   state retrieved
  arm64   v7.3.8    -> v7.4 + v2   not retrieved, new warning
  arm64   v7.4 + v2 -> v7.3.8      not retrieved, no message
  arm64   v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  arm64   v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"
  x86_64  v7.4 + v2 -> v7.4 + v2   state retrieved
  x86_64  v7.3.9    -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.3.9      refused, "incompatible with 'kho-v4'"
  x86_64  v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"

Both patches also apply to mainline ec4bfec84a86 and build there without
warnings. Patched mainline to itself, and v7.4 to patched mainline, give
the same results on both architectures, as does v7.3.8 to patched
mainline on arm64. Not tested on real hardware or riscv.

v7.3 itself is unchanged, so an update from a patched kernel back to
v7.3 on arm64 still loses the state without a message.

v1: https://lore.kernel.org/all/20261216102159.1434-1-kazuruuni@gmail.com/

Seke Kazuru (2):
  kho: bump the compatible string for the bootmem rename
  of/fdt: warn when KHO data comes without its boot memory range

 include/linux/kho/abi/kexec_handover.h | 6 +++---
 drivers/of/fdt.c                       | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)
