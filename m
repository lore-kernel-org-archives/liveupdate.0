Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371654;
	b=BCN4r+68XTM1ARDjab50PcPFf0x6EtmlOSf3mMV3G46y2RDCh8oeDzSIYBs7vRfxrq67
	 C4jRS5YRPmmfh65mNCizi7+SfVS1mUnForv4E+z2Yn+2C6zF5jp3bJMPcXngUI0QZgKRO
	 PiDbvgRvUdyJUrpO93qL8ARv3Lq2DLuE0YP8PpYrWl4+EwdPxiY/U7Bk0WOTwlV+yUAz3
	 opwZ/6XwJAPeMLuUdTX9fSYaDygG1jjwJTepVN10z70qElpwrVxE02lrYX+iplrNce7W4
	 IZbkdXdye8j/HNu8oOE2Sd3j/fJNj00o2euW5t6BchWmJdcWHe+piqqnJxCS98rZmew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
	b=G4kiPkZpwggQpHRn4ws+5ZhdjWDssBYuG71Yucrl7YVw8XlgfPo04S5gwEFlkpVUoCme
	 sDowo+pmc+w8grOwLWMf9tL7XKF5b1v3wGzhfGwFzHevBCfhY77vF9t0OBkaYyJB1uyjN
	 i5EJ1DVVkMNpFziq52orLall/4wGD3bgMYPPQ23lj5AZrJNl/8VGkCv0+SZzzwbvTa62C
	 yYxljf4W5cn/GGKncdSE3cU3yyWfJ1zvodB45X5GjcT8aW0KTlTxtxe5ThkGniNLrDDEB
	 OU5WpH/NpnPu7x4zMW4xhFjc1Jh3vTBrcuiUKZvvxMFK8FXRydOh2/Ao2TuolMgNqLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H7W3jLNP;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB9B606A695
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB9B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H7W3jLNP
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-861598e3f88so1329086a34.3
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371653; x=1797976453; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
        b=H7W3jLNP+YrreCJAowQDEHjLydaRATjXfDhdF0ZI2XYi6j5CsQcevcJoK14OFWlYgD
         b7b6/5PveIaergIPDSELarek5/o2d/iBDRA8Mfz3oycHYh3ont5jzL753b7M1GeBkdmz
         Nlwk/ljeT1kz5lz9m3PJX28yj8nkshh/N7k4kfAT/H03vmNExRta3msbizjMlMWgRZkN
         1lqDT/qZvhz3e7BxoQcNIFrCsl69Gysz/AwHApi0Xsx7sXLz/7i5XJDvbTpQWhYLjim3
         GbXESPE54wuVXMZmTDn27PfgogqMGVgA3wTRdKGpOnonKok+d+1h0VfzPeMLgJqVeCSp
         ot6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371653; x=1797976453;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
        b=vazwGrExNFMNEAr8uKVsEQNHmziLnNkPi9nVuAnvYeeLTn8A1z+Yf42bBozCLXcf6s
         1CzJioD09uurt3G7pfA4MnMG1fjorq8f9I6PrFA4m6ylZL7V6RQXleKWlFGm/iv0lHqF
         +J+nnNamC4O8TmoBZtDtikX7bhZkRq3iS8rsdHAtPTUEXgZu27SHIyHEPiLuUXzpA3Vn
         WHDHf4NQTNUo6z1Cv2FUaFOO22WPSGPf5RTLJy5qgDkB+4bmpPjuxJ9IeIX+qc5WXkam
         /4VXVp3v9MJ2vP9PAy86e8YcB+2vJueTfrhF6MCIGzBxgCZTjABGqsgSI2Zgjuyl0F3q
         BekA==
X-Forwarded-Encrypted: i=1; AL+hErHddxiTlYacwKUdUsBMfqEi0dbU1uzhVlevw05gBZ0rGW3mJcmMiGdH614WWTOu91X8oD380nUfqNCQ@lists.linux.dev
X-Gm-Message-State: AB4q+uHWUNOYq2yn1U8VsGvMo+yX2lhQcPQtaKh7jVp8gfjRHhStkhty
	sDeCs4LIaVny38kImd0D7lKvHDeOE+2wQFkIrh9naUBjRpRlKhYcBSDjqGCU97VMx3/O6jpm5Od
	vQlv/5m/Ack01xg==
X-Received: from ilax3.prod.google.com ([2002:a92:d303:0:b0:552:f0ad:7d64])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81c9:b0:71a:fb4b:a99b with SMTP id 006d021491bc7-71ff0434898mr86984eaf.45.1797371652564;
 Tue, 15 Dec 2026 13:54:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:49 +0000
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
Message-ID: <20261215215406.985352-4-dmatlack@google.com>
Subject: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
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

Read the configuration space header saved by the PCI core with
pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
instead of reading pci_dev.saved_config_space[] directly.

The PCI core is changing how it stores a device's saved configuration
space, and saved_config_space[] is going away.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
index 95e288327e45..db133cbde761 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
@@ -2947,13 +2947,13 @@ static ssize_t smu_v13_0_6_get_gpu_metrics(struct smu_context *smu, void **table
 
 static void smu_v13_0_6_restore_pci_config(struct smu_context *smu)
 {
-	struct amdgpu_device *adev = smu->adev;
+	struct pci_dev *pdev = smu->adev->pdev;
 	int i;
 
 	for (i = 0; i < 16; i++)
-		pci_write_config_dword(adev->pdev, i * 4,
-				       adev->pdev->saved_config_space[i]);
-	pci_restore_msi_state(adev->pdev);
+		pci_write_config_dword(pdev, i * 4,
+				       pci_saved_config_get_dword(pdev, i * 4));
+	pci_restore_msi_state(pdev);
 }
 
 static int smu_v13_0_6_mode2_reset(struct smu_context *smu)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

