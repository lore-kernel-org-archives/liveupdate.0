Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273021;
	b=I/bg3TiXyb2QpaCOrDmMY3mi5TH+awtSxeRWaGb6kjNPESiZiuBMeIe5xa5gWM+JCBTx
	 PFLncJuxyo+8DwKA0vC0z4FVCZZTAOQX7VhkDhTPUNTJfcfQEtWpQoaMSLgAvXt9+dB5F
	 fg5Ey3E0b+YadXGh/kHyC1TZYlSUtkwaxCkkXGfpRfbROSAFvGtrDNCDRKRYOtUW7oobX
	 MxXth5CxQQGyK2S0nKPE+2d068+2e06wDWTJbmUjdMn3qeF9XG1Dx4dmbeb2PFTAMM1vt
	 yu8i1Ijr43yKSoG+j51WCR8k9gw62una1gxu4/DJv3cm8EkL9WrThEuj1lKLAbFZOXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
	b=bYlOIV/gSEwIUoWvhSkeDlg1Nx53pzlfe7PsrLvqnepwDrTax+wcI9/bsi/u6981nVS5
	 fairRlRqDaOKXkii+Rm8Tb8koaBOD/ar1Mj+/G4SAxLRHW1Igg1Jfsi9HhUNgvBFLaudy
	 uS5bePM8qNNbcvjFoJH7BN8tkK7XU99///AGBa6FMoETUo8b52ULfbVE8YHhGdTGjxehn
	 csB8cQdD9aLPk/E9uobAp+VUjshr+/UrEEcwVajalEOjmYc0UpliR6tQyp5bynN/92p+m
	 AV9NQV67uxikAeil/xA2mh3NWePGz6Q58gd/F3+73FhD55lNOzDQFOkRGEy7SDSaxeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="c/Nns9WB";
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2B5606A699
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B2B5606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c/Nns9WB
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4ba0e4ca606so2193435fac.2
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273020; x=1797877820; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
        b=c/Nns9WB+VzXQj0kSDWrrR79/VrdgrWu53uMzWCUsezOv75PBBJOOF/a1dlsjbE60F
         Zob1jPtbcCqHOhqUhxySgDiZK3Gw6kcFuXvhV3GaWsDPkI3T7tFRWhGTRhv5YaRC4Lj1
         dbw+toCdDQNMn+Y0EiWiw/m3y3NVtCYZFlTddaemFXdv3ur4qshc2o4Cgq+ZSVeU77VZ
         6PY1OpiTVGb7+D/hRgWvMFJzh8iYJfLFGG6lZAQNeaAF8UUChDT3A/mig1GWRc8lEZhU
         A2pywXZkbx+qfIS82k4qeePYb7FvO49vwD8pYwof8On7xU34XtJ6lZNzVoDpNc1foF9T
         W/pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273020; x=1797877820;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
        b=kE6TcVWKhhr3ddo1pUGsNPkt4bvKl3lH6q/YtYYOCkC/eCfm5PgjKOuoRs7Qg/juF8
         WGOuTiLL31KnCUfOtAdFchTY+5xy8AXvWre8V/K2888+a3KhFZ1MwawqMfNBMFDWIndH
         dUWkOt8D5tcHqTcOT+c7BRdw16no8kK7w2JZa/JEOuP+t1qm2cXtO2d2da7sqnaVrdJo
         03rpDySaxaj6qEA6mL47A9IBuMr82FTknnAfD7R+OnLxS4M7nn6jt+bqE8iRWthmsTLJ
         dY6o1oE+tPOMxMu1qPQp1XTlycs24HsLw/KKCavs9M1m8C5okBJBrxIlDW+G8D7Yokyx
         PNCg==
X-Forwarded-Encrypted: i=1; AL+hErF1EfVBD6WzDGaBqYkkkl/Xq2KvdYBIbJZqGr5XchAqM3/sGLOgVRbePBwo707rIrHpkmJNCuDxkCfc@lists.linux.dev
X-Gm-Message-State: APuU4Z/+8MrPP34EZHzXobm90OWwTytctRS7LpMdpCWXganoymyDh8+O
	V0sX9/LGswEYkpN9Yf5ezy6t8dY1ppo7f9t/s0lSJKT1Lgse0lxM9SaNinOkVfAC+myySSMafu6
	gi7FLg+dGSl6dYg==
X-Received: from iong16.prod.google.com ([2002:a5d:8c90:0:b0:9b6:e72f:c47b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:6ae1:b0:71b:7a3f:4afb with SMTP id 006d021491bc7-71c623f6943mr6488548eaf.71.1797273020234;
 Mon, 14 Dec 2026 10:30:20 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:22 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-4-dmatlack@google.com>
Subject: [PATCH v2 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Build the objects of the test programs in $(OUTPUT), next to the
programs, rather than in the source directory.

The programs depend on %.o, which is relative to the source directory,
so make builds the objects there with its implicit rule even when
building with O= or OUTPUT=. Make the programs depend on
$(OUTPUT)/%.o instead, and add an explicit rule for it that also
creates the object's directory, so that programs can live in
subdirectories.

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/Makefile | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 634211c66652..31517a07f531 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -23,7 +23,11 @@ TEST_DEP_FILES := $(patsubst %.o, %.d, $(LIBLIVEUPDATE_O))
 TEST_DEP_FILES += $(patsubst %.o, %.d, $(TEST_O))
 -include $(TEST_DEP_FILES)
 
-$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: %.o $(LIBLIVEUPDATE_O)
+$(TEST_O): $(OUTPUT)/%.o: %.c
+	$(Q)mkdir -p $(@D)
+	$(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c $< -o $@
+
+$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLIVEUPDATE_O)
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
-- 
2.56.1.987.g2ec0ab4260-goog

