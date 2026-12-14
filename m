Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273036;
	b=Y6LIL85ht+h0X6uSEFtPhwN3JLuFvZqvcquvOyr3WxZRAK8vR1UWLG67cC2lc3rwLjTj
	 QUoBinl1AulQkxnWxMoXZkHzDhNfM3MaH7RwLYc3aZeyZy5k+0Cj0GQuRxhtW4mPn8a9H
	 hkOFl9pdNLPiA8zY+p3fc4AjQUeOyaXILvggRvO27L3hrEqZdZ46wHRrRZdmNg6tI5KZ6
	 4xTLOmQLMWueG/Q6HsmJbQ1qEFjopWJlsYrLvjmaWPWIHUW4z9Mq0jyaDq8Qt6I0nCDj+
	 F0OAcMOfil6NLyOP1JLNUUef5Os1QBzPFe7DZy5NUy5yjiNyNJ+uzSIxZUswJt1vpnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
	b=lBG/Rsadu7RjZGSojgOojTlGb7A0SrUBl46X1alzHVpDXwQcnqADggc20kMspXdWhZKT
	 yvYIBkmIUiC5SCfjbZyszEXF/V90H3ViWkPUWYuvauWUy0IvvQ7KBnAn8KpH2YjQJjfel
	 M5fOiJWmV2LzDQNsQI4g0QiLplRwjNrJ3F7EQFJ1GyWTJny4T83QkjFIqlhwhfSGa/uXL
	 VrVbclDBuY+f9Lj5nKZr1HxOIPLMoKMz4BXs+PgilChJUFnB5p8Z/fvT0DR5A0B2j+vpW
	 kBvrkqM33jjK0v3nYSG2jqr+rYrXX/UKjcTS1eIpyK48JojU+dr3OeTUnVASyUlUT9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Knl3yaHC;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F3260A6F6B
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F3260A6F6B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Knl3yaHC
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862b952fb06so2594677a34.0
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273035; x=1797877835; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
        b=Knl3yaHC9SktlZ8fbkas4X9a+CgX2QkyJ18PRqJPu936nbFJQGM5O/I3WlOxrMid9Y
         3yDCmSDkIJbEfZ53xBn2mZjcHaXpClkukNd2ZAts4H+6VLUJFs4o9ActWRhtCgqsvJc6
         0wqi9ApzEG03jSuvE5Oy7h67loX4+M1q/OlBZHaap4Y7oceLL+aQSr0aRqc+Jfd1wRSL
         pA8GUu1sQgpGjBxJTRsQhnbfYNedb10hlXvdaNKptbmqD/N0Hl/8Jp7eD4hE0tjMvUe6
         /rSAaiuD08JygNGdae5fH2gJuKV1/klqXJ/0ghPZTpcSVy37FWsCjsQX95aLS0RDYAtZ
         fw1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273035; x=1797877835;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
        b=OjOWx5KXP39SSulAO0r3Ks5f1zVl+oJA7mlXPRwhA6YtZB2dKQxaFQhnZ21c/1hQ46
         iqJcFB56tH026Cc/mCA/eac4XKMfCGLr2Z3NS1Bka5zdBRaQPGTyEAaT9Wrc25ZFbyDJ
         dpvR9IM2xUMxc+60eVQ1COuuTXZS9Sefl9ytwY5N1Bs042I2cgE5lSZb/Oi4MiZ8Zfka
         PYXHoJbX0wEzAW0WPtkhIN6v33EjXuFdTzNZ7H9IsifKFjjGg63Cc0AXGnWc0Ee00yRR
         Br5sUIrftOdw0J3zVrGLGSlnS4ftp/4xbc6TknwbP107dUmkHh4AfDmhDvB0UjqIW5oF
         UKDw==
X-Forwarded-Encrypted: i=1; AL+hErE4ygCNaqeyoUoihniu34GGsiwAInY9H581Z9tchf0kMmwSUYEjC1/tEJAeBVburz13dagkD6G6+yiy@lists.linux.dev
X-Gm-Message-State: APuU4Z+FlUiyJVZjxKTYK+PLW88/rJxTKLwab3I6JiMSRWcjw1UgGM09
	vrRj9Anex1qdyCiV1FgIEjzDWJqvJUTzmia5DHwivEoCBMHyqJkt7qIbGk+zMARl3Yq4qjQJ6/7
	m6+hnh8zdWr8hSw==
X-Received: from iobhl14.prod.google.com ([2002:a05:6602:f0e:b0:9d3:b408:7991])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81e:b0:71b:80a3:1060 with SMTP id 006d021491bc7-71c625019b6mr6798305eaf.80.1797273034624;
 Mon, 14 Dec 2026 10:30:34 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:34 +0000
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
Message-ID: <20261214182938.3188494-16-dmatlack@google.com>
Subject: [PATCH v2 15/18] selftests/liveupdate: pci: Test bus numbers with pci=assign-busses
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

Add a PCI Live Update test that boots the next kernel with
pci=assign-busses, which makes x86 assign all bus numbers itself rather
than keep the ones it finds. The next kernel must still keep the bus
numbers of the bridges above a preserved endpoint, which the test
checks with the switch topology.

pci=assign-busses only exists on x86. On arm64 and riscv64, the generic
host bridge driver used by QEMU's virt machine reassigns all bus numbers
anyway, so every test there already covers this, and the test is
skipped.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/assign_busses.vmtest.sh       | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh b/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh
new file mode 100644
index 000000000000..773e7a87ce54
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Ask the next kernel to assign all bus numbers itself, which it must not do for
+# bridges above a preserved endpoint.
+#
+# On arm64 and riscv64, the generic host bridge driver used by QEMU's virt
+# machine reassigns all bus numbers anyway, so every test there covers this.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+if [[ "$arch" != "x86" ]]; then
+	skip "pci=assign-busses is only supported on x86"
+fi
+
+pci_vmtest_preserve_below_switch
+TEST_CMDLINE_STAGE2="pci=assign-busses"
-- 
2.56.1.987.g2ec0ab4260-goog

