Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376596;
	b=Tw6Q0oJLI1mwZSDkFffdLdDXFLLZdSKS+kHVbjSw0L1hZO/fvTLQEMh4PtYUM5x0KLg+
	 ScdVkDrwnLEH3PrdTR8dCtFj7kNdyvxtt8VQTgEf00gRxXJep67TzaLywYLheZn+Tgu9u
	 1HtWpi5PssgpHU0aTl65qmEz0KUIq6QF8pNbWlWbiscW7aSbhfoLI0ljxrw2Ut1TWPQCo
	 Dux21ob6GKgimi7W/B71KOSsDmjt5xzm/l57oxKS99qHWRpwXvn46femAGasSBnNYyhOs
	 Qyq+9IcwqNhHY5jNglmQmR+HnYUC9Q9sOxVk6ok0Egpf+QidgHEAjCA4ndAcjZ5EgJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=allT+cXub1u/cs4GkIfzQgRLRnEIgZOMIgSHEVosm7c=;
	b=pyBjyEhv2CgjwgNifAKZtASSNoNVtpfvqXaF9kMC5xXVIEy13OqkRuQ93SwyI0SA7MCC
	 8ZrQ79sZWgUV4ThY7Xd1Rn2PNgu5akom0UPHpbv86NfjciMtbulJC2mcT4edb/dQL5sup
	 G+MX1gwbfPywSB2CiNKQqfRdegvKJ0RU5XxbB0UweKSHqR/q6UPZAtvLl6o7l7+i9HtWc
	 GS1KWLweuBRu83SwLwOvfxhczqxyXorhJ6kXzD91KiqrtDlQLczPHUfDoWtZ7XnxuHnql
	 wPl0kVM6Q6XhMYyFlmoE9Z7fzVfzX7lJYpGPYuJ24IHQdzdGqJkDVs6hICnpiKRdJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=byepslED;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FF5606A69D
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 23:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FF5606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=byepslED
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so1051391a91.3
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 15:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376596; x=1797981396; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=allT+cXub1u/cs4GkIfzQgRLRnEIgZOMIgSHEVosm7c=;
        b=byepslEDx4Xz6WiZzBPf8F0GPcRdbgLKD0HXncR1DL/eN9lk7IpTHNHl++Zs1oQMhX
         +Ean4dKOqdvPulnLCa0j+XASlQA/wgx63k+X4WPB++60igaEh3yO3LIMC2i6n3knRaBs
         c36CfAz8IyVHS/Xa86qdlu/hqHEkk07+yWYPq2ZlFKrDLA7H5dKcTTSXpgocQEnfh1Y4
         5trA1ZNunG79owP25Px5v+Qg0bNiKyTvjcZ8jyE20bc3PXV8t1yawrpCjd3lOkOF40VZ
         jxGQh8vqY9gJtiI1/wRcGqWbC5khJD8R9Fqh8IB4IQLNkrk2epykPSxE80FbUF3a6rE8
         CWBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376596; x=1797981396;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=allT+cXub1u/cs4GkIfzQgRLRnEIgZOMIgSHEVosm7c=;
        b=n1QDlgjkkXvAgd3q7d+oWu5hpaZ2UZWQutT/mXyLEdm10+9iL4NlZvNHgrlnYb1txU
         TDYWmgSgDOVXeiynEeKX7SjoKgXyLf/dtgDvMxUKgGKI+3fBK/3kRz9pesbswcOGdG0+
         ttwrqfWi4wumwKfKCbc2tQ3lo2dcminaa+RyNzdQoAIDa28m4X6bl5Y4Fl95MbRtHJau
         6aFeMd10ofsLdeWL91ya67l/SQe6VZH1oqOYcCRwZ8yhOlorqIoo8QR5+jIMoSblh6xs
         VtVKTdp20u7OWWeVYg5loJRaDep5lZZnKGmpqXSSQ3mqtTazc+4MrjZaxxwB0SftI1LB
         tlJg==
X-Forwarded-Encrypted: i=1; AL+hErHuDCgkBVbA7LWGVpOXFPV39GL/YNerZfwNhBZS45z3KHLIK17IaOF02Cs+IkG8ykq7vg4fG1v++3iW@lists.linux.dev
X-Gm-Message-State: AB4q+uGBpslv1XREOQrOtS1bC+7eFF4dTkoxNHyAvS3ov7OF3vh4N1vQ
	kWT8+MdHCpiClyAzmj/FM06kNuIcUDK3zOZMbAnzmw6mddufDEcASFydSvmIKzPLBpxHXeMrRcr
	Un33Q43wnRU5JzPddeCLT2itAUZlcjHICpA==
X-Received: from pjbcx12.prod.google.com ([2002:a17:90a:fd8c:b0:3b3:f7b5:a10a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:390e:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3b94603617emr773152a91.46.1797376595624;
 Tue, 15 Dec 2026 15:16:35 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:33 +0000
In-Reply-To: <20261215215406.985352-12-dmatlack@google.com>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com> <20261215215406.985352-12-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231633.143333-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 11/20] PCI/AER: Save AER state in the saved config store
From: Priyank Rathod <rathodpriyank@google.com>
To: David Matlack <dmatlack@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	linux-pci@vger.kernel.org, liveupdate@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi David,

I looked through this along with patches 5 and 18 -- the saved register
set and OOM / truncated-cfg_size no-op behavior match the existing
save/restore path cleanly.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
