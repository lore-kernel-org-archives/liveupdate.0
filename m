Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609992;
	b=c3nLPSaMlEAnI9El1LO3fSK5n9uSHJLD+o9/CDS8BvjyV+HeVNdMlnh51gcjfWTPIkYP
	 BB7zsCPXRzHHepDt0C4BfTVgwyZ+lU0/1OXkcwZ2NTFro9hEidXoaTniMhQzSMqSxhNBA
	 FfVJR9NVNl87V7gY67sX2zM+wbosGs8eJx+eknctGHLoYbIjkZR5BHe1Gh7ZEsixs0uxE
	 wEtXLHHIBQO9UFugnENFzw5gLaYegW9WKfdv2QeDZFooGyC2DXjKEdqdf2YdAYb7HqRP6
	 LFw4aAASd3CvUrJcOAHSty1Kcb2Zde4VmlSM8r2Il+0MKUsF/VMrWjaOgSB5IzTEtRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=A4dw/Dy8STxkQkuEEA9HfrnBUsfLP8aXzpnJd4NdLw0=;
	b=GOH2vJg6vXgALt8HaiORZu07SE1Vf+oC0eNZ7yxHkLx9RE7ct5wRtO+FCW+u2HrVHvKn
	 FBi39oFCnNuJRHCB4iAVgbwBRjV/0OT3J+68NkOq7E+xJK7iah5vk8txkgEsgodUvQ8h4
	 yQyCRCuVZKIL+M+mBkTRXtfPpWrQ3AFASH8D6voJVxK7c/VYEUWbqKLSzq45re+jQpn7F
	 8f8B65vM3CpzZRMkEvwjLumPg6X4KPWSGihfTkYmdxQWChm6N39h7+bm3NkeyHxJJHva1
	 X4/ORAy8CBSCgzT1+zSaPDchiFHTzTaUJYPci6SWYW5jeDZQZwyrXAFhHQZIsYimCWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IUYMQdkz;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B75A606A334
	for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 16:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B75A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IUYMQdkz
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f146d5607aso3295ad.0
        for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 08:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797609991; x=1798214791; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A4dw/Dy8STxkQkuEEA9HfrnBUsfLP8aXzpnJd4NdLw0=;
        b=IUYMQdkz3rW5KRidj8/bwlL4yzn1cLKWVOEnEBNS0cZYBtpMqJxF6I+adYajs9EVYR
         eT4Vstk/fvFQ4QDiD0EVFfRL23VAEJq8o0R1Uu0lSmyVhtEdSpI1HUYfuU8DafJ274Pp
         GfYs1BVLWbQbTt6BBKqyVyuTYaVQx1ZyyOCKbrz8WhBO3gogfSQOIbUgBQ2YV6UO4U+Q
         3C0TflqhIXWJioidu7m8kwzyhqgC7243wHp/+smW/1jjKFwEPNwPK4/AuDQ4oUxSOtrG
         WFstFCDZa22Pv0wZ9hDiLsregaB8ShmtfpcmPD5dBQ+ZTgJnEdC1SotGluQ80/xpCwzv
         yC5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609991; x=1798214791;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A4dw/Dy8STxkQkuEEA9HfrnBUsfLP8aXzpnJd4NdLw0=;
        b=WWjRgmhKEq0rBsrgs2oPJKLmvcfeNPjDjIIt77p4Tj9dvF/Y+oevv7BEz9pYh8ZlB6
         Df87PBDW5mFNeltSSrH++ZNjcZZPThvd07NeO3ng7+N3B7NjO6169LLyVsr63b7IFFO/
         OB0pjXnwdKfUWCjnJ5nB1gIzlA072yzDxK+Pe/Vfzb3dvJOiUgL+Ba2IryMkLOrfTbod
         +jq1EjO+h1ZGoUE/twkV45v6bvh+QDKAhFM/hMgZbsOfvdrL7NJdRNHVouLARJbaoRIY
         Kj9HnmkVmzUbM7KtiOn44VjVoC3hdam/h15T0x/donakAbahYCljNeucfTkmE0g4KIep
         OPaw==
X-Forwarded-Encrypted: i=1; AL+hErEx0FVgIqdSjRqMJlgLEF0F210tDoFNIPMR1W+Psn4hb+R9Rlriy7kRFkdvweAtILfm6JjKlNVZm/Jq@lists.linux.dev
X-Gm-Message-State: AB4q+uGY23Kf4JtPpBr9W4LwOocntSumbZmSg23N8+ATigH4trqruYt+
	DcsNpfwtgtcX8tx7tixrtXG3rBXP2EnHLBOprJ1jB5x8HGx1WnYX3mspfeUfBHmtMA==
X-Gm-Gg: AZFdTZe6TF+MlYWVBOSLeYgb75JXlby+yoeXMcshCw4hwKbySO/NmRZSClWKu/MH2FI
	ZYl15HPc6cTy5kxSx35P8VhFEOhlI+fXYChWMnFPJJDgoNX5tvHvNxq7wsuEiz4GjtRpBaIslMc
	b0Jg9f8GtP5JE9h/sC7hezTyxawJgDcqDlIO+h245t2Fx9kYo5uYR8luTGmrVCl/7oCjTLJiF6k
	FBwc/hxCPdteqOh4NpQ/kbkYJV1Wbr3TKHlynBqo45VWyPSDYzjOhWT2II7I1awbdh8QceGsQH4
	sl/2r9ypnRC5qofQdDJqyHd8Dzp3XS6iCi614QtIhsIFYFEQLO0QLr6OOlTKiTNEQNfUxeqhi7F
	9FZZyf1dNiqTI97fc/qM75aJo2IuiBsQg2cRZ0ERiJ5ziLYEjj8Kua4lRTuYa9GjBU5NOYyESSn
	zM//QPskA114QxaUaqit9Fyy4yD2lp4VIjT+2woA/RzavqweoGYyebL21hFNeQIJMff0N8f8nvZ
	LgsT4D42eoeG1JA4uQIEzpn+rfYsV3QtLNJn209UfsR6oXfNqcog7O0DEc9BJaxLIu0UuubiIbq
	mW4gVaJfvl+xRZezjVsdHJvY0VxEem/h8sAbPbnZeHXP8/UplXy+NrRXiTRar0LOqV4xccYBFmQ
	tTllm5OWrRXextd+oLHkX+BLZ23etEsP7IQ==
X-Received: by 2002:a17:903:22ce:b0:2f1:b8a0:2234 with SMTP id d9443c01a7336-2f56d05242fmr1658915ad.32.1797609989893;
        Fri, 18 Dec 2026 08:06:29 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a4b1ccsm212381a91.2.2026.12.18.08.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:06:29 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:21 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 10/18] selftests/liveupdate: Add a test driver for PCI
 Live Update
Message-ID: <ayVZ_dbknx19fCwd@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-11-dmatlack@google.com>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214182938.3188494-11-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:29PM +0000, David Matlack wrote:
> Add luo_pci_test_driver.ko, a test-only PCI driver that the PCI Live
> Update selftests use to preserve PCI devices. The driver has no ID
> table, so it only binds to devices whose driver_override is set to
> luo_pci_test_driver, and hands out a file for each of its devices
> through /dev/luo_pci_test_driver. Userspace can preserve these files in
> a Live Update session, and the driver's Live Update file handler then
> preserves, unpreserves, retrieves and finishes the device with the PCI
> Live Update APIs. Other than enabling the device and bus mastering, the
> driver leaves the device alone, so that tests can check how the PCI core
> treats it.
> 
> The driver lives in modules/, a directory for the kernel modules used
> by the Live Update selftests, which the selftests build through
> TEST_GEN_MODS_DIR.
> 
> Add the driver, and tools/testing/selftests/liveupdate/pci/ where its
> interface header lives, to the PCI LIVE UPDATE entry in MAINTAINERS.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Acked-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  MAINTAINERS                                   |   2 +
>  tools/testing/selftests/liveupdate/.gitignore |   3 +
>  tools/testing/selftests/liveupdate/Makefile   |   2 +
>  .../selftests/liveupdate/modules/Makefile     |  20 ++
>  .../liveupdate/modules/luo_pci_test_driver.c  | 278 ++++++++++++++++++
>  .../liveupdate/pci/luo_pci_test_driver.h      |  53 ++++
>  6 files changed, 358 insertions(+)
>  create mode 100644 tools/testing/selftests/liveupdate/modules/Makefile
>  create mode 100644 tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
>  create mode 100644 tools/testing/selftests/liveupdate/pci/luo_pci_test_driver.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bbd8d7748bd7..6d4a175d1571 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -21643,6 +21643,8 @@ F:	drivers/pci/liveupdate.c
>  F:	drivers/pci/liveupdate.h
>  F:	include/linux/kho/abi/pci.h
>  F:	include/linux/pci_liveupdate.h
> +F:	tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
> +F:	tools/testing/selftests/liveupdate/pci/
>  
>  PCI MSI DRIVER FOR ALTERA MSI IP
>  L:	linux-pci@vger.kernel.org
> diff --git a/tools/testing/selftests/liveupdate/.gitignore b/tools/testing/selftests/liveupdate/.gitignore
> index 47c670bf532b..9bf744e4f138 100644
> --- a/tools/testing/selftests/liveupdate/.gitignore
> +++ b/tools/testing/selftests/liveupdate/.gitignore
> @@ -9,3 +9,6 @@
>  !config
>  !config.*
>  !Makefile
> +
> +# Generated by kbuild when building modules/ in place
> +*.mod.c
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 98982cd236a4..82e7ea3f9314 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -16,6 +16,8 @@ TEST_GEN_PROGS_EXTENDED += luo_stress_files
>  
>  TEST_FILES += do_kexec.sh
>  
> +TEST_GEN_MODS_DIR := modules
> +
>  include ../lib.mk
>  include lib/libliveupdate.mk
>  
> diff --git a/tools/testing/selftests/liveupdate/modules/Makefile b/tools/testing/selftests/liveupdate/modules/Makefile
> new file mode 100644
> index 000000000000..6efbbd21ecc5
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/modules/Makefile
> @@ -0,0 +1,20 @@
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# Kernel modules used by the Live Update selftests.
> +
> +TESTMODS_DIR := $(realpath $(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
> +KDIR ?= /lib/modules/$(shell uname -r)/build
> +

I tend to agree with Sashiko here. 

Dev machines and CI builders usually run an older host distro kernel 
while building a newer kernel tree and its selftests. Because KDIR
defaults to /lib/modules/$(shell uname -r)/build & TEST_GEN_MODS_DIR is
set unconditionally, running `make -C tools/testing/selftests/liveupdate`
(or `make kselftest-all`) compiles against the host's booted kernel and
can fail because the host kernel doesn't have linux/pci_liveupdate.h.

It also leaves build artifacts in the source tree when OUTPUT= is set,
and picks up the host's KDIR on cross builds.

Could we rather default KDIR to the tree being built
($(if $(O),$(O),$(realpath ../../../..))) and gate TEST_GEN_MODS_DIR on
$(wildcard $(KDIR)/Module.symvers), similar to
tools/testing/selftests/mm/Makefile? vmtest.sh already passes KDIR= and
MO= explicitly?


> +obj-m += luo_pci_test_driver.o
> +
> +# Ensure that KDIR exists, otherwise skip the compilation
> +modules:
> +ifneq ("$(wildcard $(KDIR))", "")
> +	$(Q)$(MAKE) -C $(KDIR) modules M=$(TESTMODS_DIR)
> +endif
> +
> +# Ensure that KDIR exists, otherwise skip the clean target
> +clean:
> +ifneq ("$(wildcard $(KDIR))", "")
> +	$(Q)$(MAKE) -C $(KDIR) clean M=$(TESTMODS_DIR)
> +endif
> diff --git a/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c b/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
> new file mode 100644
> index 000000000000..6a7f57853598
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
> @@ -0,0 +1,278 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Test-only PCI driver for the PCI Live Update selftests.
> + *
> + * Binds to the devices that userspace points at it with driver_override, and
> + * lets userspace preserve them across a Live Update. It has no ID table, so it
> + * never claims a device by itself. Userspace gets a file for a bound device
> + * from the /dev/luo_pci_test_driver misc device, and preserves that file in a
> + * Live Update session. Other than enabling the device and bus mastering, the
> + * driver leaves the device alone so that the selftests can check how the PCI
> + * core treats it.
> + *
> + * Copyright (c) 2026, Google LLC.
> + * David Matlack <dmatlack@google.com>
> + */
> +#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> +
> +#include <linux/anon_inodes.h>
> +#include <linux/fs.h>
> +#include <linux/liveupdate.h>
> +#include <linux/miscdevice.h>
> +#include <linux/module.h>
> +#include <linux/pci.h>
> +#include <linux/pci_liveupdate.h>
> +#include <linux/uaccess.h>
> +
> +#include "../pci/luo_pci_test_driver.h"
> +
> +#define LUPT_FILE_NAME "[luo_pci_test_driver]"
> +
> +struct lupt_device {
> +	bool incoming_at_probe;
> +};
> +
> +static struct pci_driver lupt_driver;
> +
> +/* Returns a reference to a device bound to this driver, or NULL. */
> +static struct pci_dev *lupt_get_bound_device(u32 domain, u16 bdf)
> +{
> +	struct pci_dev *pdev;
> +
> +	pdev = pci_get_domain_bus_and_slot(domain, PCI_BUS_NUM(bdf),
> +					   bdf & 0xff);
> +	if (!pdev)
> +		return NULL;
> +
> +	if (READ_ONCE(pdev->driver) != &lupt_driver) {
> +		pci_dev_put(pdev);
> +		return NULL;
> +	}
> +
> +	return pdev;
> +}
> +
> +static long lupt_device_ioctl(struct file *file, unsigned int cmd,
> +			      unsigned long arg)
> +{
> +	struct luo_pci_test_device dev = {};
> +	struct pci_dev *pdev = file->private_data;
> +	struct lupt_device *ldev;
> +
> +	if (cmd != LUO_PCI_TEST_GET_STATUS)
> +		return -ENOTTY;
> +
> +	dev.domain = pci_domain_nr(pdev->bus);
> +	dev.bdf = pci_dev_id(pdev);
> +
> +	device_lock(&pdev->dev);
> +	if (pdev->driver == &lupt_driver) {
> +		ldev = pci_get_drvdata(pdev);
> +		if (ldev->incoming_at_probe)
> +			dev.flags |= LUO_PCI_TEST_INCOMING_AT_PROBE;
> +	}
> +	device_unlock(&pdev->dev);
> +
> +	if (pci_liveupdate_is_incoming(pdev))
> +		dev.flags |= LUO_PCI_TEST_INCOMING;
> +
> +	if (copy_to_user((void __user *)arg, &dev, sizeof(dev)))
> +		return -EFAULT;
> +
> +	return 0;
> +}
> +
> +static int lupt_device_release(struct inode *inode, struct file *file)
> +{
> +	pci_dev_put(file->private_data);
> +	return 0;
> +}
> +
> +static const struct file_operations lupt_device_fops = {
> +	.owner = THIS_MODULE,
> +	.unlocked_ioctl = lupt_device_ioctl,
> +	.release = lupt_device_release,
> +};
> +
> +static long lupt_ctl_ioctl(struct file *file, unsigned int cmd,
> +			   unsigned long arg)
> +{
> +	struct luo_pci_test_device dev;
> +	struct pci_dev *pdev;
> +	int fd;
> +
> +	if (cmd != LUO_PCI_TEST_GET_DEVICE_FD)
> +		return -ENOTTY;
> +
> +	if (copy_from_user(&dev, (void __user *)arg, sizeof(dev)))
> +		return -EFAULT;
> +

Should we reject non-zero dev.flags with -EINVAL here? That way
flags stays usable as an input if we ever need it later.

> +	pdev = lupt_get_bound_device(dev.domain, dev.bdf);
> +	if (!pdev)
> +		return -ENODEV;
> +
> +	/* On success, releasing the file drops the reference to pdev. */
> +	fd = anon_inode_getfd(LUPT_FILE_NAME, &lupt_device_fops, pdev,
> +			      O_RDWR | O_CLOEXEC);
> +	if (fd < 0)
> +		pci_dev_put(pdev);
> +
> +	return fd;
> +}
> +
> +static const struct file_operations lupt_ctl_fops = {
> +	.owner = THIS_MODULE,
> +	.unlocked_ioctl = lupt_ctl_ioctl,
> +};
> +
> +static struct miscdevice lupt_miscdev = {
> +	.minor = MISC_DYNAMIC_MINOR,
> +	.name = "luo_pci_test_driver",
> +	.fops = &lupt_ctl_fops,
> +};
> +
> +static bool lupt_can_preserve(struct liveupdate_file_handler *handler,
> +			      struct file *file)
> +{
> +	return file->f_op == &lupt_device_fops;
> +}
> +
> +static int lupt_preserve(struct liveupdate_file_op_args *args)
> +{
> +	struct pci_dev *pdev = args->file->private_data;
> +	int ret;
> +
> +	ret = pci_liveupdate_preserve(pdev);

Should we hold the device_lock(&pdev->dev) across 
pci_liveupdate_preserve() as well to avoid any races with remove/unbind?

> +	if (ret)
> +		return ret;
> +
> +	args->serialized_data = (u64)pci_domain_nr(pdev->bus) << 16 |
> +				pci_dev_id(pdev);
> +	return 0;
> +}
> +
> +static void lupt_unpreserve(struct liveupdate_file_op_args *args)
> +{
> +	pci_liveupdate_unpreserve(args->file->private_data);
> +}
> +
> +static int lupt_retrieve(struct liveupdate_file_op_args *args)
> +{
> +	u32 domain = args->serialized_data >> 16;
> +	u16 bdf = args->serialized_data & 0xffff;
> +	struct pci_dev *pdev;
> +	struct file *file;
> +
> +	/* The device must be bound to this driver before it is retrieved. */
> +	pdev = lupt_get_bound_device(domain, bdf);

Should lupt_retrieve() also check pci_liveupdate_is_incoming(pdev) (under
device_lock)? Otherwise, if a PCI core bug leaves the device unmatched as
incoming, retrieve would still succeed, and finishing/closing the session
would call pci_liveupdate_finish() on a non-incoming device — which warns
and then panics in pci_check_all_devices_released() when the FLB refcount
drops to 0. Failing retrieve with -EINVAL could avoid that panic?

If this is intentional to allow stage 2 to inspect LUO_PCI_TEST_INCOMING 
via GET_STATUS, a short comment explaining that would be helpful

> +	if (!pdev)
> +		return -ENODEV;
> +
> +	file = anon_inode_getfile(LUPT_FILE_NAME, &lupt_device_fops, pdev,
> +				  O_RDWR);
> +	if (IS_ERR(file)) {
> +		pci_dev_put(pdev);
> +		return PTR_ERR(file);
> +	}
> +
> +	args->file = file;
> +	return 0;
> +}
> +

[...]

Thanks,
Praan
