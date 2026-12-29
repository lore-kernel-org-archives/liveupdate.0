Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556724;
	b=txW5ZNL4yIw+FY3psWEDU4ICGTYa8UfK5KIS5aV7jee4wu2TfEXIqz9B2zMJyW+rooz4
	 5oQL2chZhukUuyFGyK386mjmWC9gB47jZ1BytRKiO/qQQVd+1ylBGEtYS3mKAlIlvkjHC
	 u2pubXbK2zdQJhrPgycquGxAos30Wz2gXWH9CYQW+R8tMdeb43u9p3Z94EibKTG0y5ft0
	 Gq0OlPR39gu+3nzAiR3pE3xUgyHiRWRIz/fHgmidm4TI/OKN2kOSkei+SoxS8WnSgc1j9
	 ZMZH6YFSveP9m0Fhb4BsQ5a1AD+Rl/JAFbHM/sl8JQ6isJr9DjUdG2evLv8X6uBPXZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
	b=FqiFD43ChFHWe/tLnn2XDdBCFMyRFwoaXHJbcURR5x0UoVuGBG8UJgRbJnTUEFyLTEWM
	 MXru9IjRiC/2j55j9UA79EYNus0CfbygbtR7HRQnnvLJAr9/DvQfnIQ20cl6nx71Erpjy
	 fJwayE6A+yCHtGklbOY1kdmE9/D8BVjmQlab568MS8WRHdVpRB/q7j9o+z0hhkvGNpkCr
	 kapDEZHOMFLW7DLJ1Y3/FRjWZGXI4h7quAf6UVfErT6TsZlZaQiYXgfzu4DgQ16V8NcMw
	 kKWqE5/U6cOC4Azh+Q0IpnjZ2DYIcOGRjII939NXhLWzp3nucD5tyka0eXBCEYzpPrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KWk7bWa/";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C50E606A68C
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 15:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C50E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWk7bWa/
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso42044465e9.1
        for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 07:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556722; x=1799161522; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=KWk7bWa/pC4MlBJwV45hvl2F6LzkVb98bQhvactxelWSGWfkd5PKZ2JBsvgBHLunUN
         Cj2zvxEEHVNiI8ikCZgQBFRASgEF6sB/YFSFg5GwOi/w2Gho82kotsUAsGgiQtPSyPNs
         sasYcl2UX8yGscL4AMN6Qc7wYTUlNMmMCd/sITsqd4ET5NIA6z70LD1LeePBGE5g4qiw
         81zTsBxvXqeuFFHtjBHXOysVdJhBsjDbgTVaorXlQixY/m3tjRJ4o7so+JcOuWhORKmJ
         ZST9n/cu2UdoTtoV51ScLKpf3Um4eXkd62DG3GAVIFnwA8Eis9++qrFlkfoDk13D4ps/
         3csQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556722; x=1799161522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=xRKxGrWeK6TZF8Q3OZMIpleifEAdHY3RUH0ffQ3YJ6+zQOHWAAhqYtwdfWGYxYrLcZ
         t1z28sWWHopz/XX5jHek0GbTYEQlCSk0kDaxkvB2SIqmNkCXjqc1V75eGECxv+oWsfR3
         fLLmOa94a4oAvvIE7tj1ivldokURn7qUUX5Ed0RGd9q1dBP8lfYwHNxSCEGCf6Ol4TnK
         xyEQfZt0xVbrJCEBtqUY5hZsvNYF5uhlU62vkvp/GCxr2abdN4A6v90E2aobutDcAX4S
         cLSfMtC+oWplychSZitV0q8a46NrZl6Bc65Zz6TboYFWaoZcW59ABOtWBOSAze6AhJN8
         P82g==
X-Forwarded-Encrypted: i=1; AL+hErH8338hkG8AhJw676gmxMTaktgjShSfWyLUOG7wc2d21V1IxCDyfRNhyboyfwgLH3L8M6ECzfrUsCDr@lists.linux.dev
X-Gm-Message-State: AB4q+uH+cr1hKBDCFk7l8rkiLFR9fVLTsEzg3Z5kITiielERGi9K74FG
	YkHZ6jWTo8S6Dg3dBuVgjBTBy4300fspjQzpDwKBAY6p77ERzb3/TUZB
X-Gm-Gg: AZFdTZcfrExFQ8bssKZa6JECgYpRB8jW3RfFoaQO8dHxmXQElIdFChZWOO1Oo3H0Pt8
	bHwIqvOlJeI9JvM6aKFdUQK1yxMUJXnXeXmO5alMh72sDGbK/+vdT02V95lmWdu3KiQ+gZp2l4P
	xQTV7T5JWW21/HwCX9pRhmtreGy96uKevEcH4fR6s1DyiALRTOgLTN+TJMZ5rNMfTvR+Ynb0nai
	008sLgdBK2BGWckU3ZOi2Kv0q5SQeYgZ5Qe/adJNOmAw4+O78L7/niSU4YHPWuEx1h5JaIzMhBv
	CeJJxuVPbthqkD0fzXQ+k+KFKJ1ukSZlRyIWcKa+JVS8fsygycK7CDWJ2QHHvC8cbyLVzZpoIXH
	i1vuUK3IA/muCvOPgZN2S5X4ZqECbf6wfzZuXoc/Ui0dKH1ja9J00cTVvFoZ9bRPX+L0DmUpKt+
	dYXZ+Fd0mYEWA9PzpxrD1j5bznOKA/3wtP9qYcmplq0+jVev5R1xv7VTlJm5g2x8SD96qH2+coH
	6ObKlD2VHYbN11+DW6deCp0jN/Q3HA1237n1xkDk9Wp82jZaBLdCaqR2XkWbU+jJ3D6F3IkHVos
	yGTVD70i0VAy/yWmFOJVEDdx4mn9i6hEq9XB9/9Zr4rjOARDpMW5KnYFhoq+BK2j0/Te68GYL+O
	Y+Cjs49YcsmRjXmsPHMUm9cVrmpKA+R3k/gk/mx/5Y+5KTLk8o6tdHGuq5gZuNAXObsTyesch1g
	==
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr368175965e9.11.1798556722462;
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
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
Subject: [PATCH v2 1/2] kho: bump the compatible string for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:04 +0200
Message-ID: <20261229150506.1644-2-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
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

Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") renamed
the /chosen property that carries the KHO boot memory range from
"linux,kho-scratch" to "linux,kho-bootmem", but left the compatible
string at "kho-v4". A v7.3 and a v7.4 kernel therefore claim the same
ABI version, while on device tree platforms neither finds the range the
other one passes.

Change the string to "kho-v5". The comment above it still said
"kho-v3"; update it as well.

Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 include/linux/kho/abi/kexec_handover.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/abi/kexec_handover.h
index 2f4fb9c63..6f12f5037 100644
--- a/include/linux/kho/abi/kexec_handover.h
+++ b/include/linux/kho/abi/kexec_handover.h
@@ -41,7 +41,7 @@
  *   restore the preserved data.::
  *
  *     / {
- *         compatible = "kho-v3";
+ *         compatible = "kho-v5";
  *
  *         preserved-memory-map = <0x...>;
  *
@@ -62,7 +62,7 @@
  *     };
  *
  *   Root KHO Node (/):
- *     - compatible: "kho-v3"
+ *     - compatible: "kho-v5"
  *
  *       Identifies the overall KHO ABI version.
  *
@@ -90,7 +90,7 @@
  */
 
 /* The compatible string for the KHO FDT root node. */
-#define KHO_FDT_COMPATIBLE "kho-v4"
+#define KHO_FDT_COMPATIBLE "kho-v5"
 
 /* The FDT property for the preserved memory map. */
 #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"
-- 
2.43.0

