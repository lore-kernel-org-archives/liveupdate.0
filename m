Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273020;
	b=3LnpYPi1BFMwtmb6mQNL9NMS4UGUlDZtk50ZqYW64cjrpmFS80zZGsGouTwnidUl6N68
	 X84kNFT8NsV8iG3MFAHX4fWw8d2S0brQBdiLcWrCRwZXTq/mWH4bOpo0m9rjeSiJBTiWB
	 dIb7J1kJoCgzI/XQUkecpLEaGTB5T5utKRN0fHJfUgHlhCPot06TmXBJ24JhtCBi5bSkp
	 ToUa0DA58RxxvpV0qhJa0sSl8J2w+ItgAssDc9aw4JuthyXHvOSj2ZtrMCjfrM8mx8dfB
	 g7gf9Ba2xFhY15QG/jySsw4BG1oXcIC6qlxP+mCg3UpQJhQ5wPOhWFvhp/waSkUsGKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
	b=bY52Yk4lCI5MiALCi7gGm7jKBuxwJ0NdB85enMpCqVEYBxLTK/xC9wLSp9KxBv4WBJSY
	 Ry0PmmDpJTwY/vE4yU2a2FLlYWAtLMyuB+mwxVsa7mXYtMGgoZ8Ygg3OB5B916k0ZQ6gO
	 GaCxw+E9naXAo4xxox/T4nHWJAeM3sCBtbf5dCl2NTlgpazADzBN2E+JUBQLHxEgwcFTr
	 9yzN3k7DFcImp4hhmXlNA8jtX5NGBVZYGr7vWTJvLwj0SFQK8uxoMSceNEZwGcVsO3xa+
	 GI1UBivQaz0Wry2J/GUFs3RxA1FgbW9/ALPCe4UvvQq/NcZ1O7GV6AYimfpZ8ra6Mvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pHQee9ON;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9D1606A686
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9D1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pHQee9ON
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8649a867ecdso562063a34.2
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273019; x=1797877819; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
        b=pHQee9ONVQJ8rBMgDbwN1G2HCb4yKdAxKs+VyKHeb0H8sxIYqT8DoMY8N50mS8Msvu
         vUVfHeN0JeF5Qk+8bkjP6Bmtq9dQdvohEJGE4MTuQTYd6dDA5eK7AmDW3ZLcOOqhMmnw
         v6KzfoxDmH+VwST90JSS2bUvq9Cs0eX57/gzqCcIs4svAjzHCVfGNtg5yi+tcfzHD9j0
         0ppxaXU/p07w1SfxogvUpJ5eibLrziJkoJZ7TvyrB2dS0w08KwbL1Pgi6b9PvVoEFNrw
         D6ylhEab2Cw01qteksI0WBl3nXqoKeYsPypErT6nxRuu2tzaDSMlTSFw36lvB1+ckeA0
         BoFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273019; x=1797877819;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
        b=wO9SCoM456vrffIGztbcsnBtfzLrMLTsnGtcnxbugxiQ5A2GoCIr1A9DxkXG6T5vmG
         uaiEw9RCAbDAmzVUyGpEhe0s9tkjWhEuSZRkhv0BJjBAnoW5EdiQ3wRw7i7UO/BAN/yJ
         3pBVHt8IaphWC2fCNWUl6dWG+K/VjtlzQSuATwd7ESxGGSuRk5AFc3kNGt8fgvo8qsso
         sbYMnFd6WGvZWArXi0yUAi9FQK64fbzYHQwtiUv9/Quxtf+f5SDnaqSQOabKyMv+diR4
         uiG9ou1EXaSCiUT05PTOUpCzpLRDrPayRIQtU1rP9hxdub8nNqyE7qY4kvK+VOl05Kjo
         lCiA==
X-Forwarded-Encrypted: i=1; AL+hErE4W1sDfr3gu0QeLKWFelR6jD6LrrGKJTdwARwmsdc1BOCnOfvwkYCm+YeN5C2DDTTx9ZLC2QL4pmb6@lists.linux.dev
X-Gm-Message-State: APuU4Z8nOMsVr9/s82ZW3RQ1bc9qt929Ehv8Qa+5wm4Gdg97Sgp+fPfC
	wNk0hLVd74aWXA99NIeXoFsiLNJd8AtIlcCUl6PeEDpdKeIybGAfWmy75LyxdLUC+G5JBVg9PbI
	di2gAGs3tYby5Lw==
X-Received: from jafm13-n1.prod.google.com ([2002:a05:6638:8c4d:10b0:624:4cc5:bbac])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1693:b0:71a:e0bd:ad07 with SMTP id 006d021491bc7-71c623d2cbbmr7093668eaf.42.1797273019010;
 Mon, 14 Dec 2026 10:30:19 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:21 +0000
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
Message-ID: <20261214182938.3188494-3-dmatlack@google.com>
Subject: [PATCH v2 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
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

Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
run-vmtests.sh reports it as skipped rather than passed.

skip() exits with KSFT_SKIP, but the EXIT trap then calls
ktap_finished(), which exits with KSFT_PASS since every planned test
either passed or was skipped.

Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")
Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 70a8d978077a..6cbee44cd27e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -50,12 +50,20 @@ EOF
 }
 
 function cleanup() {
+	local exit_code=$?
+
 	if [ "$KEEP_WORKSPACE" -eq 1 ]; then
 		echo "# Workspace preserved at: $workspace_dir"
 	else
 		rm -fr "$workspace_dir"
 	fi
 
+	# ktap_finished() exits with KSFT_PASS for skipped tests
+	if [ "$exit_code" -eq "$KSFT_SKIP" ]; then
+		ktap_print_totals
+		exit "$KSFT_SKIP"
+	fi
+
 	ktap_finished
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

