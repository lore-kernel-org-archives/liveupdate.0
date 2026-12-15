Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371652;
	b=SGrVKC7FSVGj40VjdjlzywGovrBMO7b3ObaL4vdK0QQvzNMUme9PszUERTuogsSZvae6
	 M6m7uN4BXkF2RFA2xHUFxoRRwlE6erolkkwcCsSCY132VLZZEkLpefIAhVHsgeMmvvUP+
	 T0U2LFcH8pBC1h0sgte+iIzrajZ59l1XwzA80yUsZIbsBDXwYYHQ0Km770HTpMdZlKzm+
	 MPnsVz+K0Pdrv1Fbf8C7ZWfPPnhZ3lxAPB/NscpA9ukpZZJUL1WAVMb7HnjNHvzO4kfN3
	 1VAZBog8jkU576No8EAde5ZTkyr3K5vIO5nvxkQKfHEU2Ft3133h1P6YJuEzTtv5q2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
	b=ISIOWlhhEq+Z3BeizPCimQ7v2OpwiKGNTRyuox4AA+lBW4uc9dz52HDk7CfZl7iConuZ
	 1aE6Vrrfho5WDuT6p1md8oKcisUGjiroCfIfHF8Eu59dBTMkrjE4K55LH/9KL4PGrEEKS
	 ykHUHJjxT/4HvZHWQzPj01+yhcPt5EglM0YdoOMkJGnWXXF9byyzYuVcK0xj7Htg8mv1P
	 W8pswjITb/fmJXGBMxUzgwOBwm4jghM+mVJWPXL2wE5oRnBGB9+IGOs0FqclXi7K5LofV
	 Uj9SAjsRiOk2xi+YByWHHUW8lWY1WF2ytxLCjgqpohsnm4ufw8KbKRk06qo98b5O9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T9eutnaf;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6B1606A334
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6B1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T9eutnaf
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71c802b53deso1018016eaf.0
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371650; x=1797976450; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=T9eutnafqUnnUkoLbC3dFZL9QHgQE7z2voktLSYN/vHW7/fiJTls3BZT+MRsOv+CSx
         eoL/xfz8Z3h//bXgvTVlONM5N6K1sZQMS8rxuxKTUz0Mj1rAQuE6jtwCb7LviADkpCWu
         QZF1hSmBy5BpLnInAdXFNHgP5yvJF73NLEzcHXpe3U2/i/OmWHWaZp9bVzkU50ds8Vc7
         DdMhnob4Qcvwh1zbBAIgfItV+fGlP17OBqX1BJEQ9pFm+AyWKKAfIFsH3s0W0gKJHwFU
         Xo+AwJ/nAK3uPvjhvLJWAdG4RiTaYAxfN1fQoLjOsQucLSZiWKHwxbobQwdu2Zf0/Pn4
         CEHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371650; x=1797976450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=JVaM+jbCwwD4eFr4BGfUgCIxqswRNazy08kAKJ+4S/v+sJZ+bQMZ/BqtkaSpwecskP
         PYjStXrze5hEdrvnIv8A9/o5RI9NAXJW2n9AuJGdcyooe2NuomUnJtOYI0CbqN+guq1J
         AA63svMq8aacdKZ2nALY/rX0k7Qp0ZqbWkKwe7MW9iquY/DXDHt7AQlX2NrIT7AIDaCc
         j/z7ktYQhiYNyjxw00IsHKtaCIBBNyJh2uqZ7cErE6wMbQgaSxtH2PI5kF6GOcCPGkVx
         Ycvah6rlcDnB/jvsL9ztO/RoenkQy9ypC1r4iYvrT/P6PrYibgZYz0J5OxwpbpALE1Fx
         0lkg==
X-Forwarded-Encrypted: i=1; AL+hErH3WYbHQI4FKOQfLc1fVJeCJ5gs5sW4MjWb5mPUSfoaBqydBsTQK/SZ/kcBGGrx4z1VjoVh3gsl/hR/@lists.linux.dev
X-Gm-Message-State: AB4q+uFwjzlznGAoQvn4kesySJUc/eib4Kcg8Cf9bfFQlQc5kcssSv1C
	0DDuowC+vIv8NttiL3HxVvXUYxb/jap6MEyJfk+4uoWhd7mg3k8cNHh3WpmZDNLuvtBrSIdBGHs
	3cJJvxVQ6Rp/oxQ==
X-Received: from ilei19-n2.prod.google.com ([2002:a05:6e02:61d3:20b0:54f:e2c8:e431])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c753:b0:71a:fb34:af74 with SMTP id 006d021491bc7-71ff1f25680mr75221eaf.27.1797371650438;
 Tue, 15 Dec 2026 13:54:10 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:47 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-2-dmatlack@google.com>
Subject: [PATCH v3 01/20] scsi: stex: Don't use pci_dev.saved_config_space as
 a scratch buffer
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Save the configuration space header in a local buffer around the
secondary bus reset in stex_hard_reset(), instead of in
pci_dev.saved_config_space.

saved_config_space holds the header that the PCI core saved with
pci_save_state() and restores with pci_restore_state().
stex_hard_reset() only needs somewhere to keep the header while the bus
is reset, but borrowing saved_config_space overwrites the PCI core's
saved copy and ties the driver to a field that the PCI core is about to
replace.

The device sees the same configuration accesses as before.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/scsi/stex.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
index d4899816f7dc..7f14eeab6d18 100644
--- a/drivers/scsi/stex.c
+++ b/drivers/scsi/stex.c
@@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
 
 static void stex_hard_reset(struct st_hba *hba)
 {
+	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
 	struct pci_bus *bus;
 	int i;
 	u16 pci_cmd;
 	u8 pci_bctl;
 
-	for (i = 0; i < 16; i++)
-		pci_read_config_dword(hba->pdev, i * 4,
-			&hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
 
 	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
 	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
@@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
 	}
 
 	ssleep(5);
-	for (i = 0; i < 16; i++)
-		pci_write_config_dword(hba->pdev, i * 4,
-			hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_write_config_dword(hba->pdev, i * 4, config[i]);
 }
 
 static int stex_yos_reset(struct st_hba *hba)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

