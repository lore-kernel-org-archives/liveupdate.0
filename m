Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371668;
	b=EbO4/FJkGQuW5sqdJWjNHaZf2UyEssGM2jybjA1glNK+9Q5ueoGa7ByTMRyZ30BtkrI9
	 x1/CtGl1UwJ7t60G7/KWZ/RitmswSMcLVHbx8m6i1BgOKsXIvvwQGV6Q5H7LLr+AA3u48
	 QpRGKq0T3n5fC0UcSpHiXHuS0nHXh4ZOKdrEoDPiWKW9y4jvno0hEMR2PgiSR5ONMZpIz
	 ywO32d3IfTEn1TrkTqKCR8IOMnbC9E4wCqhBnEa7MLl18RhUb4oF5zX1cL3lEUhh9xYpI
	 kRJY9ulfrnnmZjTqub57poJNw0+7A7XyaG94G035+F5T6a+D+8SMeTXorsoT+eXu1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
	b=fyaFsbgRv69Kh6EBm65/Hs3GV3TzCrppZ83tbf868iFNfePS8HRZmupUtwvzKVK2sK4b
	 2vw0HgHiVzqP5v8SB8yYdOuiQe1zwpY2YpExGHHGlLc3t8oJC4sFNaWjvz/n/3BIlY4K4
	 wMXu+8yAHz3x5lWoE9SYQdEZrYBcjl5htvhfus8KedQ2/CaI7rLORZRX/arhx7v5WbQY2
	 UFcj2i/4UPNdSSGOY0IjgFb1KcNE8Vwo3luvvYci5jWTOHnR2mLYueA5azrojWi4v+r2n
	 41fLf7/eCz6aD4lchWAYlS9irqRp9h3uJoNALkD8wz2UZ6drs3OXcGPLTKUur7YND3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y0oXvWRC;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3803160A6F41
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3803160A6F41
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y0oXvWRC
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-866122ebdacso1016340a34.3
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371667; x=1797976467; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
        b=Y0oXvWRC+JFAGdJ1ArTM2vAInF06ByfLqDLr3Looft47YIg0riko1WRgHzhnmckJYe
         lu8u0TNJ6be4XTCtXEF1kcBzLreMGclWiM0VsFHidjAhKZejaMqX9Sosqk+PrbxC7lYs
         TyH3rm8SPUQhci0XRkvQGP64+xCOz97eCSWqIVoKD/r2OCxTeL2unFzPykZcsJ7vzsdu
         rW2u2PE5Vpj0ODEIj+3BjFL0jUC40Dw4h8jlNCGh6i8IoGkq5OkFECVeGgpslzHZQSdm
         N8mt4UiVq2x37HBG40KZa6l4AqPzG1g8XmvMzmOL7jp1wn06NJDu8HeR5JF/vTTtGEB8
         X1vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371667; x=1797976467;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
        b=ccp7s3zaRZkOZ1om8dFqF9j4dlGZ1KWxn5IzHIuiqKEcOeNQ9FuHDDSASHPEU2iDPe
         k9RofY1UvWVdtVPDmHxK3k+7lUreG1yOjHoj+Jv/jrREWnEsq5RcuOkZiV2DYw5SWckV
         kGhzRj9P9rjGfsueQCcsnSJqPxboG7h2I+AICubD09eNx5aHeMBTCUrCr9EAtgyqWd97
         oPjDl9O+tWXUMneX548aolC1QAtM0QyNj/9PoZBuk+M8uEW/FZJGtmgL3DPhHfh+secY
         bxKbSIH6I1DwHz0M2iuxoKxSJUax1Ah/LSvULRa18I9H6fH9z0CKQsf1iHat7QNreIQe
         sMVg==
X-Forwarded-Encrypted: i=1; AL+hErFJYa9M/IrN6brKPNyIxzDqVn9BsQ/iCCOp0euoLmkDjsXbmPOfT4idu08ZZW4Vzec72K94d+r1zOAh@lists.linux.dev
X-Gm-Message-State: AB4q+uGxmqvCn0P5DvwLxGMB1qfoFpgNNZyUFlTdgzkGamwmPc1c4SNr
	uRACihmPJiiCfU/Ur2x2DI9IeQp3tKJVWOZZPn2uAQ2nadkQEPUgGEZgQSI4RjCuRcfc03y7/A0
	wwAxV7z0zyk8YMw==
X-Received: from iobgr5.prod.google.com ([2002:a05:6602:4f85:b0:9c7:85f4:7637])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:83d4:20b0:71a:e0e8:bbeb with SMTP id 006d021491bc7-71ff7ec53d8mr47730eaf.88.1797371667171;
 Tue, 15 Dec 2026 13:54:27 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:02 +0000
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
Message-ID: <20261215215406.985352-17-dmatlack@google.com>
Subject: [PATCH v3 16/20] PCI/VC: Split the VC Resource Control restore into a helper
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

Move the restore of the VC Resource Control register out of
pci_vc_do_save_buffer() and into pci_vc_restore_res_ctrl().

Restoring this register is more involved than the rest of the walk: the
enable bit has to be preserved across the write, the port arbitration
table may have to be reloaded, and the VC may have to be re-enabled
afterwards. Inlined in the middle of a loop that is already sizing,
saving and restoring three kinds of register, it is hard to see where
that sequence begins and ends.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/vc.c | 51 ++++++++++++++++++++++++++++++++----------------
 1 file changed, 34 insertions(+), 17 deletions(-)

diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
index a4ff7f5f66dd..5b507207d56d 100644
--- a/drivers/pci/vc.c
+++ b/drivers/pci/vc.c
@@ -168,6 +168,37 @@ static void pci_vc_enable(struct pci_dev *dev, int pos, int res)
 		pci_err(link, "VC%d negotiation stuck pending\n", id);
 }
 
+/**
+ * pci_vc_restore_res_ctrl - Restore a VC Resource Control Register
+ * @dev: device
+ * @pos: starting position of VC capability (VC/VC9/MFVC)
+ * @res: VC resource number, ie. VCn (0-7)
+ * @ctrl: saved VC Resource Control Register
+ */
+static void pci_vc_restore_res_ctrl(struct pci_dev *dev, int pos, int res,
+				    u32 ctrl)
+{
+	int ctrl_pos = pos + PCI_VC_RES_CTRL + (res * PCI_CAP_VC_PER_VC_SIZEOF);
+	u32 tmp;
+
+	/*
+	 * For an FLR case, the VC config may remain.  Preserve enable bit,
+	 * restore the rest.
+	 */
+	pci_read_config_dword(dev, ctrl_pos, &tmp);
+	tmp &= PCI_VC_RES_CTRL_ENABLE;
+	tmp |= ctrl & ~PCI_VC_RES_CTRL_ENABLE;
+	pci_write_config_dword(dev, ctrl_pos, tmp);
+
+	/* Load port arbitration table if used */
+	if (ctrl & PCI_VC_RES_CTRL_ARB_SELECT)
+		pci_vc_load_port_arb_table(dev, pos, res);
+
+	/* Re-enable if needed */
+	if ((ctrl ^ tmp) & PCI_VC_RES_CTRL_ENABLE)
+		pci_vc_enable(dev, pos, res);
+}
+
 /**
  * pci_vc_do_save_buffer - Size, save, or restore VC state
  * @dev: device
@@ -311,23 +342,9 @@ static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
 			if (save)
 				pci_read_config_dword(dev, ctrl_pos,
 						      (u32 *)buf);
-			else {
-				u32 tmp, ctrl = *(u32 *)buf;
-				/*
-				 * For an FLR case, the VC config may remain.
-				 * Preserve enable bit, restore the rest.
-				 */
-				pci_read_config_dword(dev, ctrl_pos, &tmp);
-				tmp &= PCI_VC_RES_CTRL_ENABLE;
-				tmp |= ctrl & ~PCI_VC_RES_CTRL_ENABLE;
-				pci_write_config_dword(dev, ctrl_pos, tmp);
-				/* Load port arbitration table if used */
-				if (ctrl & PCI_VC_RES_CTRL_ARB_SELECT)
-					pci_vc_load_port_arb_table(dev, pos, i);
-				/* Re-enable if needed */
-				if ((ctrl ^ tmp) & PCI_VC_RES_CTRL_ENABLE)
-					pci_vc_enable(dev, pos, i);
-			}
+			else
+				pci_vc_restore_res_ctrl(dev, pos, i,
+							*(u32 *)buf);
 			buf += 4;
 		}
 		len += 4;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

