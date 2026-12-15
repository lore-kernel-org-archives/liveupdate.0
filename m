Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371666;
	b=m/SEiwQeG3pTTYeP4Hh3jzvlGlVVz4+SgXkwFgaf7Iy6nixHq+NayEd10TNPT5SUPnIf
	 m3uXW3bJbHpudSHQ34kliuiUksFmeJdR7Xo2ruMVvclW/IE6LVq+e/cS+jFhh4hELvmfo
	 PUJLr4dnylCXMYtMhFwj3QyXglUH2f7JVrXaX+K/LNjEy0GE3LSEVYhbzRLsPRwaI4g2T
	 33Faom6pkHWq1mD+nfcyXuUSb3RxBiLdRPBF+ACb1ODdBF+lRLnd29XR20WMe1by8nEzb
	 YueVsJg51vPWbh1WpnTJ8FC7r/GU0nhKAkYAVF36Fi0AkKzu2bXRLS1sZw/zEdSFyLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
	b=kQVh0lUErJudxVlXDdcLId/6Fk2RvbJJiktJFGVCUKc1M4UR3Vv+BwYFCo8OalwAtZO3
	 NvtPRjSbpVD+HuNuzMtjjUkj/dTQmeGGDBhC9GydqxjLnnPr2mwp9jir0hp+r/DerqFsp
	 595xhr/eaPQ2Fk3LGIsGvM2B0NDLuhYmJ20fHTBszrOfJDWRzineVH/DKZLNtpfuMgvBO
	 2EmHSJG5E3+W5Sl0LwK9VUVWzWNtr8LMJa2ybS9Z0j1L2lgfpnU4wTfBKsJ72GZosEh3+
	 liP7c1xPNGcFLln7S8Wpr4mVDpYmnNlwm66lwMxDsAyEZP+RyXJDTZpFuHexQBuqeXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gP38LlmW;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255B560A261F
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255B560A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gP38LlmW
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71f0c240aeeso249390eaf.2
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371665; x=1797976465; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
        b=gP38LlmWG1sB8iItLHMufJ3TGcuGWU0skK9tcxIHpohn5fNMAyKg7LGUCT4W5dsfig
         VcFOJMDNSp/RFW3KTw6TD0GWZ9RvQFUGruWvl53ki/mYZraMKJh6YyXRTyrMHBQnQHRf
         FVCJHdfRURA+kbSc3KMtiY+aR/vdd9Prkq/bsvfUbha8QfGOPra5UMcg7sQwt6FIJdik
         XXZpeqV+wUt2Fgv8xV3P9bfzavcEU4G2pskBqZTkqiBNUbT86POuAM/7vjWwqLIs13ar
         7EPaEqBtSvXHsjTSfkvFO4GzM5UXoLYQgVbXeD5WBIR7nBYifldOBO94mud4x95F6CBX
         DCjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371665; x=1797976465;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
        b=OHfLtEcrrl070DP0wrgmht1hONCM9PVUO1XWWFWUJYZ2G892KD03oCZhO54aXM06i7
         AuN3zIMKl+U9ClWsfsy8AoTOxje8gX/IWc8AjU7ogM4E0sDY7CJdtAtcWHZF1UeC+o1h
         lPgVQ9IRvjGctm6cEtnUzT01NpnpOmRX9Fh/Qxo0/yD6exhwiYIqTJxio9+Q8BcsrWbH
         xxfE4EayYgga+hmsdiI1h/WYUT2Eji0TOW2CIoqF3B8p/S63rqqFXZkwkjNCgOeOEoge
         gEbDxoPZ6dpbFLDfNoNWYwRslglrxEUsYkC1/FZXdWDEekyacDsxGMRqG5xCDowOViEX
         8Uxg==
X-Forwarded-Encrypted: i=1; AL+hErEJjJHksBvQVDyfRXTygTHCjFgULFICEIGxqgQJXe8a1qJ7ZTLEAuCUETdgJPpyjXhvCuWQvXgF/yt3@lists.linux.dev
X-Gm-Message-State: AB4q+uG4UAzdZIeRApnsYZbTBM+ev9rPGFR213XZ6SgJIJy9c3AaJ9c1
	t7B5eCWaTk2gHCM+daEa8y265boYtX7MY+4wPvUjRc9aBKGbjnJqcXMztArFTKrJsWuFnN8EnlZ
	IQWbZtvhQQza3Tg==
X-Received: from jagi4-n1.prod.google.com ([2002:a05:6639:44:10b0:61a:c6d0:40f4])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:99b:b0:71b:87ac:6eda with SMTP id 006d021491bc7-71ff7513317mr62196eaf.73.1797371664861;
 Tue, 15 Dec 2026 13:54:24 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:00 +0000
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
Message-ID: <20261215215406.985352-15-dmatlack@google.com>
Subject: [PATCH v3 14/20] PCI/DPC: Save DPC state in the saved config store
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

Save and restore the DPC Control register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

DPC Control is now saved whenever the OS has DPC control, i.e. the host
bridge has native_dpc set, rather than only after the DPC service binds
to the port. Reserve the register in pci_reserve_dpc_state(), called
from pci_dpc_init(), only if native_dpc is set, and save and restore it
only if it was reserved.

PCI Firmware r3.3, Table 4-6, bit 7 says the OS must not modify DPC
unless firmware granted it control of DPC. Until now, DPC Control was
only saved once the DPC service bound to the port, since dpc_probe()
allocated the save buffer. The store has to be complete before device
setup finishes, so check the grant itself instead. native_dpc is final
before any device below the host bridge is enumerated.

Key the save and restore paths off dev->dpc_cap rather than
pci_is_pcie(). The old code relied on the save buffer existing only when
the capability did, and the store has no per-capability entry to check.

Signed-off-by: David Matlack <dmatlack@google.com>
---
This patch should be applied after commit b7e91bf93854 ("PCI/portdrv:
Bind DPC service based on host_bridge->native_dpc") in the PCI tree's
aer branch. Without that commit, the DPC service can also bind on ports
where the OS owns AER but not DPC. DPC Control is not saved on those
ports, so DPC is left disabled after the port is reset, e.g. during
error recovery.

 drivers/pci/pcie/dpc.c | 42 +++++++++++++++++++++---------------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index 2b779bd1d861..1cf683ef813d 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -45,34 +45,20 @@ static const char * const rp_pio_error_string[] = {
 
 void pci_save_dpc_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
-
-	if (!pci_is_pcie(dev))
-		return;
-
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_DPC);
-	if (!save_state)
+	if (!dev->dpc_cap ||
+	    !pci_saved_config_reserved(dev, dev->dpc_cap + PCI_EXP_DPC_CTL))
 		return;
 
-	cap = (u16 *)&save_state->cap.data[0];
-	pci_read_config_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL, cap);
+	pci_saved_config_save_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL);
 }
 
 void pci_restore_dpc_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
-
-	if (!pci_is_pcie(dev))
+	if (!dev->dpc_cap ||
+	    !pci_saved_config_reserved(dev, dev->dpc_cap + PCI_EXP_DPC_CTL))
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_DPC);
-	if (!save_state)
-		return;
-
-	cap = (u16 *)&save_state->cap.data[0];
-	pci_write_config_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL, *cap);
+	pci_saved_config_restore_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL);
 }
 
 static DECLARE_WAIT_QUEUE_HEAD(dpc_completed_waitqueue);
@@ -400,6 +386,19 @@ static irqreturn_t dpc_irq(int irq, void *context)
 	return IRQ_HANDLED;
 }
 
+static void pci_reserve_dpc_state(struct pci_dev *pdev)
+{
+	/*
+	 * The OS may only modify DPC Control if firmware granted it control of
+	 * DPC (PCI Firmware r3.3, Table 4-6), so only save and restore it then.
+	 */
+	if (!pci_find_host_bridge(pdev->bus)->native_dpc)
+		return;
+
+	pci_saved_config_reserve(pdev, pdev->dpc_cap + PCI_EXP_DPC_CTL,
+				 sizeof(u16));
+}
+
 void pci_dpc_init(struct pci_dev *pdev)
 {
 	u16 cap;
@@ -408,6 +407,8 @@ void pci_dpc_init(struct pci_dev *pdev)
 	if (!pdev->dpc_cap)
 		return;
 
+	pci_reserve_dpc_state(pdev);
+
 	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
 	if (!(cap & PCI_EXP_DPC_CAP_RP_EXT))
 		return;
@@ -499,7 +500,6 @@ static int dpc_probe(struct pcie_device *dev)
 		 FLAG(cap, PCI_EXP_DPC_CAP_SW_TRIGGER), pdev->dpc_rp_log_size,
 		 FLAG(cap, PCI_EXP_DPC_CAP_DL_ACTIVE));
 
-	pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_DPC, sizeof(u16));
 	return status;
 }
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

