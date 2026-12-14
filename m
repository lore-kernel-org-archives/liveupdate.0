Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273019;
	b=LrcepoOZr+MhAwP2uaTZb8+C8w6FfBPdN8zWqgcUPxfTOwTBKXoplIjxAAbXFFxe7lLh
	 42njV6H50VSeCCisQq5LTgUVYkQuNL+ShOeFsctzY5RAsmxePwYVuZ900vjgJxhoc/rP3
	 KKtibXSIr3ims7x4XxccT2JP7RpY/8ijDBxr+53yUYacnvnWSIWgfjjh3yHIZLsxPINym
	 c7OUHLSXlkX3TIvHOgNksn5pK5wN0DqtcXxrdxhmOEHCKxx9ECJvt4cHoKXI7n2GzqVsU
	 cSA4Z2cvaxA5mGy4fNwY1ZvartScJXBXwRvT92L8NpDjZ4SFDzN2XnFsLG5ncGX9pNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
	b=DaVuZWgQ71mawGYlM/ksvUNJ2SypVI5IP8tLKM4d7Grhfqn7T4sSkOcYwGN2dXDy9gwV
	 2xGCAMElbddiozABJNJUVoXTI5ZW4JHenMU46jxGa9u5xlTaS1uB42pd9c3cVENPQxEhm
	 vv3RS4g8MHWX55WIzVfCNBdcFT11ikffrtun3xkAFc7Gj6ezjT8VtYcmFEnz4f3oau9Mr
	 jHFaRNOjH78T8Scoy/E2Hh+11Pd1Ic/mHYP6zYoqquXW3142mhx1ChwwEzpAZvG8PtxQO
	 2jMtxIrDZitzWz2PVi6um/dW3EL42RaKV/ryBDlV88QZmUKGtLywmLJK88iyzpzhmVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NlAFObAg;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BEDD606A327
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BEDD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NlAFObAg
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71bbae270c0so4405673eaf.2
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273018; x=1797877818; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
        b=NlAFObAgtUZhGGXGWrrcOlZtQOwsL3V4MV0MFNQcEN5ehhOR8IxPQOSFFW+0zcx8Gm
         2z4VgYzfIHqdUz7+5LcpvPd2mdV3nAaMrgfLRso/QTgs7DVqvIy67HZLdtCMWRC84R7M
         MrVAmgZx7x8mQA/hGrSXl83jIqT12tWpz3y6kFb42S4Mfm3eHweqaF/uIoUKLJiq16pl
         L40qRv4dMY71islkhLuxB7B1nvgRNrNDBOu4c3Pb10UUw0jWQfY0sWZSbJpKn9Mk6Ztx
         g2Tb+SUPSbVIt7JXAbeEeL8KjvjuN2kh0miK4HisllVEPlYllL6MxWvcMrvyXtXLZDVu
         Fgsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273018; x=1797877818;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
        b=mGMrk4VDUeuu0GF2QJhGPEw5pMxb+Sorq9S5WlDIXsFAf9zSY57UJ9qxDE2zJYSpzn
         ZJe488nqcpzvn7YVz5INnjnu6+32I+u0WoJgr1R/AoJjYEsY/Lg2t3+nioMsiEFkExB4
         CcAa/ktB+LUf8hjNNCrVt3/h8Grs0zow8H23hdhL6l90NDMDtSh07wQjr6QtpZH7OyjK
         5u+CF79N0sXK53+WWVTFlLw6nbBpyyrH57thjWM/fOJrXpQ9aETRnvZ3UBU4ShVMZD2Q
         rncruY3jvYsIq8/4ohyhRJHsQxvhd+Bzj4q+5TaF7+RlZJD2tpyzxO3xiadFz/DBeap/
         h91w==
X-Forwarded-Encrypted: i=1; AL+hErEpj7CVhzhuh85xTLtdASzV1nRopXUVKMPDGVhapgg8pDkSYA/OKBmIwONTAjKbnin/I3rVfCZlwv9d@lists.linux.dev
X-Gm-Message-State: APuU4Z/M12D0+H8fx4+XowvrHGUcvnP6qmAZ4Ou3y6UEgS4WSWFCWQvT
	UnCbFHC31FxmWIfTOYruU3ap9d4z9bOWKorJxESjfDVYaQFWZTcLauoc9tVng5u9jg4x8fa/IBL
	FlD1LCvLmLBSUQg==
X-Received: from iobgl19.prod.google.com ([2002:a05:6602:4f13:b0:9ea:45a0:994])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:859c:10b0:71d:88e8:ca27 with SMTP id 006d021491bc7-71d88e8d393mr48162eaf.81.1797273017959;
 Mon, 14 Dec 2026 10:30:17 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:20 +0000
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
Message-ID: <20261214182938.3188494-2-dmatlack@google.com>
Subject: [PATCH v2 01/18] liveupdate: Export symbols needed by modules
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

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so that drivers built as modules
can register Live Update file handlers.

Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
This patch is also included in the VFIO [1] and IOMMU [2] Live Update
series, where vfio-pci and iommufd need these exports to register
their file handlers when built as modules. It can be dropped from
whichever series is merged second.

[1] https://lore.kernel.org/kvm/20261102153656.1431701-1-vipinsh@google.com/
[2] https://lore.kernel.org/linux-iommu/20261123044949.3610702-1-skhawaja@google.com/

 kernel/liveupdate/luo_file.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..de6c7fe6f4fa 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdate_file_handler *fh)
 	up_write(&luo_register_rwlock);
 	return err;
 }
+EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);
 
 /**
  * liveupdate_unregister_file_handler - Unregister a liveupdate file handler
@@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveupdate_file_handler *fh)
 	luo_flb_unregister_all(fh);
 	list_del(&ACCESS_PRIVATE(fh, list));
 }
+EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);
 
 /**
  * liveupdate_get_token_outgoing - Get the token for a preserved file.
-- 
2.56.1.987.g2ec0ab4260-goog

