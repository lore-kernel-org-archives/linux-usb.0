Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095072;
	b=EYsjDT4xFcw7Xlx2g6c7oMZAXQ+prCC+QH2k+OzFUE9mZYCZ0mf7xB57Ki/pqlzwQz3k
	 9aymCQWAZcbhUAESAzKIjs/lDlMP2APV+Id01PsZW86vOoxcxzBGqeaPDaRwNJjfviFAV
	 GOojGBRMXj0RMlZYla8krt2v4iMjlNPoHGmLq3GAeyYdkX1uS4IdQEbG1eFRnX8Lxux13
	 MwaAazqqkRsPldSP59BLAaegxbS7UL3BPpKs4TVWOacDxQRotQy8OkJpW0Wf0kpShQF2Y
	 P0vy1J3s9e+/VmB8+FB7ByeeJKBrsK0RhP+RDkd/gkvAAkqA6KwdNiIHBdYskN4FknQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CdniD/qtlCQeXvQaYk3G/x7mZxeNAVLuB08ijRH0/nA=;
	b=FW+wCTY5i13ptvPkJ14mk5I/+rF7HuWVC7vZRN8bHizPGYu8Db3txthB5DF1MFNpIUmN
	 KdFh7zSA/UZYYcVDWazoKrtazkiH+QzPpgHh3poy3R8e/GTEfkquKqFIq+9wY8QklNDSy
	 GU2KCCqQT02bIyuK6MEefNWB6V40XnqtyNFxQfaJMMvCc5nszCG9cNKV1bw/thrGg5lIt
	 FyRMbdNA7v9TXEO73e+VHnqQZdUXtsDRVmOGmNSmOcDmsJ6zvHCJeNHGiRsElDKcg0r7U
	 y6Gpbg7lqpMOAy8Zjq7wm3u9HsubhQA/Ut5Rm+qVCJVgsKKafY7Q+KRt5n3wUJu9Ymg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=ZVEdr+dj;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DBB606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 17:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DBB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=ZVEdr+dj
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94a08e4f95eso191366885a.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797095071; x=1797699871; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CdniD/qtlCQeXvQaYk3G/x7mZxeNAVLuB08ijRH0/nA=;
        b=ZVEdr+djqhutYZDVe38DDPyafuISUHZvv7p1qyvzgC9WXp9OqZ3UoobAA/9pZz5KzT
         e6DqAOrG5ny86cteVlPWI5QxOf/NpyUVrviNOLFUFXhabml1tyBh+7PFY2bceNkPPlGP
         kvh7NhOcVUWoTu//HcKzCIj/+hbUiKrHas3OXCl3P3qMdOFOMgQFg0V9MnjDXX7yRQXg
         o1ry17wB2LIfUkMr3Lb/HJlodYP6a3P68t3Yi23N8OA14Fh6ej/udNMvYZ19eHh72asc
         JnRjJqhGbinlnn2n63srCvq6PF4XyF56d+B4ZBZHt8d8CxLnen9n8rAceRCUEQfGXhBK
         pn5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095071; x=1797699871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdniD/qtlCQeXvQaYk3G/x7mZxeNAVLuB08ijRH0/nA=;
        b=jHyATpBdQy95zGEz4tEzjP4k/cuv4y4ba0mWVEGm8ECplvA+I8abW+oejdZKaBFM/7
         5YcYbvb8fHtbpH08NAYZs3MZS/2w1xuOvj2FqtqoVCBmpXEC358TqLRZnUlB7Zc5XY9i
         kAfQbxwQiwsqiAjtwKqVn2M2NFtgDJwrpdGs6LEdj0e16RK1mA8ESD6slYcmJ7BbcWDS
         wTt9aTd2ciWAXQJwExoq7GaUHZyCQsu6/a7mE3FVEBeg0tlc+LxvVBWGHJPzyTyro+8G
         L1oWIfx4phaWsVnxJ+F8knLqvHmosQytI/6vUhigMmPDGS3YLlP70CMewZW+MtkfEIId
         nFJA==
X-Forwarded-Encrypted: i=1; AL+hErHZCmcqGzQHERVX2sG7u9xxqKK6f9IENTPFGLrN1Z9HYv2X6uIh/jRydbr3iclP/WqrKkummBUksUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+daEdxAUHoc0yKUYBaYIWdf+6FIWCH/eufH9J7/hpV8rymnW1G
	MmkrWV+X05cBFXgFqHSaXg0T51OMXrb87gXnetA35EnNqgON/MWA05RmJPBPC3fR5Df2J8Z21Hd
	Vq6o96Q==
X-Gm-Gg: AZFdTZcc5uDDdsoFgERgARtwYay11XsLPHUQklcjImAhXPhR+Qmz4wLRGcD9RnsCnZ9
	6W1mQNTGecX+YMmNZgTYRUx2smIrXmj+HKMy0N3ph1KuT0mtJp3PkQYLLXW29j3ZkU36FfgxyCf
	/i8iigmEf81afkT4Abi5PZsAwFcNQANDJoF4vPTnvR8YD7Xcvo/Lr3hLGUCTuL5ZSOlkznCwgAJ
	Yb7lYztrH1D9vISBiKKsT/iaJPTICnZzHo6otJDoJhc0ZYIu/87wGLxy05om0HqRrP9lvgZ96NK
	YYkIidDOmpiydI8sFsLi3RVE86qYqPZP/5lHRHXn2BCDlSPhLq2GpxcqTgLTq5T/8O85lLxRpAa
	KT1NOv8NSCc94wlwGlBJMFHglWuw3n1VlW1QsluA3Lj51kGgPyVYtuKCfFvVo8s2FmfnbNkIiNo
	cJg9WXnBVq+frE0fbOxNjDvCO0XpPfBvkycem8q1ExWftZzjxSKyLPFb2Xmtuomz7/yzvNitRbT
	TTtqJFzW9KG7qRDOMFzDLJZm67p4CLshNGmZfdfu87GEzvCt81S2Y/JRilPExmTy1VIH5baJPcw
	dL+mmKJLtvpQ9njMMk7pKynoKbvy9vJf8SIwR4VuiLULjY+NMns=
X-Received: by 2002:a05:620a:4488:b0:94a:9c82:94d0 with SMTP id af79cd13be357-94b00219381mr243888885a.8.1797095070877;
        Sat, 12 Dec 2026 09:04:30 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c86sm503391385a.19.2026.12.12.09.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:04:30 -0800 (PST)
Date: Sat, 12 Dec 2026 12:04:27 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: net2280: remove sysfs file before unmapping
 registers
Message-ID: <2f6395fa-e9dd-4c30-8066-68c10b3b2477@rowland.harvard.edu>
References: <tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com>

On Sat, Dec 12, 2026 at 05:54:00AM +0000, Lingfei Cheng wrote:
> With CONFIG_USB_GADGET_DEBUG_FILES enabled, net2280_remove() unmaps
> the controller registers before removing the registers sysfs file.
> A concurrent registers_show() can therefore read from unmapped MMIO.
> The callback takes dev->lock, but net2280_remove() does not hold
> that lock across iounmap().
> 
> This can cause a page fault in registers_show(), as observed on x86.
> The same cleanup path runs if usb_add_gadget() fails.
> 
> Remove the sysfs file before calling iounmap() so that active reads
> finish while the registers are still mapped.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
> ---

> diff --git a/drivers/usb/gadget/udc/net2280.c b/drivers/usb/gadget/udc/net2280.c
> --- a/drivers/usb/gadget/udc/net2280.c
> +++ b/drivers/usb/gadget/udc/net2280.c
> @@ -3598,6 +3598,7 @@
>  		free_irq(pdev->irq, dev);
>  	if (dev->quirks & PLX_PCIE)
>  		pci_disable_msi(pdev);
> +	device_remove_file(&pdev->dev, &dev_attr_registers);
>  	if (dev->regs) {
>  		net2280_led_shutdown(dev);
>  		iounmap(dev->regs);
> @@ -3607,7 +3608,6 @@
>  				pci_resource_len(pdev, 0));
>  	if (dev->enabled)
>  		pci_disable_device(pdev);
> -	device_remove_file(&pdev->dev, &dev_attr_registers);
>  
>  	ep_info(dev, "unbind\n");
>  	usb_put_gadget(&dev->gadget);

As a general rule, removing a device should undo the actions taken when 
the device was added, _in reverse order_.  Since net2280_probe() calls 
device_create_file() last thing before usb_add_gadget(), 
net2280_remove() should call device_remove_file() first thing after 
usb_del_gadget().

Alan Stern
