Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262557;
	b=QQNL7fQ5kb06m2Tyi2up7K7MC45lQIF9s2C2KzQyef6181ENhpJDLNYjotZsAE9PzH77
	 HuznSgX0uJiQ5frRVaUDOjsHo+rnIuj6nH7MfQH4e09KeTYDsjC1iBp/beY7KGrAnbMQ9
	 /kH20fPu7D3yWy8tbjJPr/jlFsIN6eXz7Ytu69EQYinhe5iZrzhposYS0Ez2SgG8BeSL2
	 jTyCDssERL3kCROQSzudTuAgDptlGJzMd7epagcNmJrLDxAfIjUVtV5dqDsxbgq4cYOVo
	 BHsPltXSfBnI8Uylrxk64eNQ+dQGOK4ebs+HfTTekh/cRk/f83DeFFXgDMXQgp+JkvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=phr2HeqKToAhfbiwqWwEEycNhKJX7WY2J/7tBi2DHXg=;
	b=v74tXaoqGABxEpN4Oy+qA95bzJK2Uhwyi7xOElPfhCZ3gWZkMJdEOvufyC/eQBzRW0Ui
	 unG8ZAsLl5SDcynylc2nDfVmZ/T9s4bZxYSRdorAXuIAAJNuMyItsNRgKcj53bvmwAuC0
	 TH+n5mO/Er+giqLai4WJZaAKNcLDWXVKaVT9C909q8xNCFWxdHM5REv9c0s22XXHyCU+i
	 oTUoZAdZjcDvvvck53M9sq8DtLujAZKRGLRnDSniNfuYQI1khpjMFyBQdJFdu8VMU4ZYN
	 X01kal4yp4dtK4c8YzUO2TEW9mWE+uhndVVuekKOKS80r0XkZFvUPc8+GPHHW00WdmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=G1a6EI6P;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC591606A32D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC591606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=G1a6EI6P
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-53634b8328eso30892671cf.0
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 07:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797262556; x=1797867356; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=phr2HeqKToAhfbiwqWwEEycNhKJX7WY2J/7tBi2DHXg=;
        b=G1a6EI6PkPI52IXHoe7hMavaG6zF/gy2BHI/cjdM50f5NJK0Lx6ieec/Jw74zT3Fz7
         +exVlijjMfM8uBVZgZSiYOJ77NKCIO28fyk5NPzJ+dLLt+rnYf8JSABChqujO5Mbj0dP
         oReF/5Db0eg9muW0+o0jOONqo1JoXkOkg5PmomP5uMeJP1n5W08MgjMS2i/Uya8tSuKl
         wXPTVhdfTpd5o6W5Qqvli7J4ox8da4nTZeweX5/Utd1sb+mEMkUvxK0UbgXzu7iHKle1
         iS7DjnSg+08ZYHZQQjfQL2ZH1A9s4ucCCdQpCftz1EafCVUdyN5jmuC3jXoJaeP2oZ2K
         i6zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262556; x=1797867356;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phr2HeqKToAhfbiwqWwEEycNhKJX7WY2J/7tBi2DHXg=;
        b=r4L263EKkhuVhXwMReM1N8QoqP6k38d2HocP96vInqwzHpM5hJs7R0J649Av5UyhV2
         CduGOHYL9l9AmE5XboawrV2QdtOjGgKZsBlATERvh1St8RyZR7vkHtvmc7V4IHSblaVp
         tvs1sn6A7eJREBj3IPuvO9KeUIAo7n4wzu9IFLWtaYs2rQUBejlP7eVoXK+UAZpiajm0
         RgUSD0uxJaWF3nKQFoxvrcCzgJNar99/rm5WHolcfUJY2D8YKnnU9B7qmiUDR2nhzBgk
         JdkeEyXfDan+8icKYkkrYwAIDPBgKMN5WpdPZEnd4K9AtB7CS9qlu3BAU4gd6Vw24s1E
         zVig==
X-Forwarded-Encrypted: i=1; AL+hErFxkG5i724cpkwBzZJXQKhDMzwzdgBDE8y/zgJk/NwZyr4M0TlLiAtRf942MzS1XLqbPOOTyQg5ndk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BznXNd2f9H221XpGjdmN/RpmjAQsugGz5abCDy3R8DJ0e9AUo
	M+k+809UyHqixpR5MZq/GIPjrhlcKi6tXSLM1vjgvIwAhf2fp/DOwGmu+8oXZK2kUA==
X-Gm-Gg: AZFdTZc3ZLtjSw0V4EyBfptDLx9E2yIsNTAd7vxnWLp8Pn0f7T8pdnoX/1bFyfd2LiT
	VPCanc6PTawIjVHd8RzvmVvoMCrsIzp7DC74dcf5ngMeiDHMRGmKjPwY4exwONvA/uHWOZVNP7U
	rntLsaTEV2phvpyz57X6bLhUEtOBytspSkcnL7VAhW2BY8MSdDcG1M0XxzBcYDbx9CUdVJBCC8f
	riqLROhg1l/jKjuIq2zAQx61W3wfAmX0vGzCpTacbiqeI+1VbN4VPcSLh0fw5t3ykmXsMi26OoH
	U8Z6ftYD/qEVxg8kjWrm7hPmvOsnq0nLKUPvUUhqhiLPSHQZCavFR1938qVFdU04MEDKn+Lrj5X
	2hUVipjr0eW63KW98NeQbZFA941OWTUDtsNYN1QhnqJKKNWpNR6OdJ+pQNZjnSTAFifTud1EUlI
	5RyENLOkRraQMi0weamRQ2XqeMVn3QyRvJMuB+1YFwJQF+L2A9h/5wXbDa08Q9SzYquCTApuFWH
	8MiVR0K30rCAmBbUI+Ocpm0qLbu/ksAzNacnZxLkFsuC8yurVXrogZDuR2WTvEb5hm3n1UWsOgg
	7x3T2+/5hbqeuhuh8Fk3O3zPxpz+96ONPkP5HrJ3+Da7K3NPVt6TXjZaounsFPrde5Oc
X-Received: by 2002:a05:622a:164f:b0:532:d202:3280 with SMTP id d75a77b69052e-55eab58c3ffmr132029211cf.17.1797262555547;
        Mon, 14 Dec 2026 07:35:55 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd7a5adsm43341191cf.25.2026.12.14.07.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:35:54 -0800 (PST)
Date: Mon, 14 Dec 2026 10:35:52 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] usb: gadget: net2280: remove sysfs file before
 unmapping registers
Message-ID: <66291499-6076-49ea-b0f7-fa929082728b@rowland.harvard.edu>
References: <tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com>
 <2f6395fa-e9dd-4c30-8066-68c10b3b2477@rowland.harvard.edu>
 <tencent_DBD88F0D640F9895CE89A80EF6320F73DC06@qq.com>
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
In-Reply-To: <tencent_DBD88F0D640F9895CE89A80EF6320F73DC06@qq.com>

On Mon, Dec 14, 2026 at 06:09:42AM +0000, Lingfei Cheng wrote:
> With CONFIG_USB_GADGET_DEBUG_FILES enabled, net2280_remove() unmaps
> the controller registers before removing the registers sysfs file.
> A concurrent registers_show() can therefore read from unmapped MMIO.
> The callback takes dev->lock, but net2280_remove() does not hold
> that lock across iounmap().
> 
> This can cause a page fault in registers_show(), as observed on x86:
> 
> BUG: unable to handle page fault for address: ffffc90001a0002c
> Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> RIP: 0010:registers_show+0xa5/0x8c0 [net2280]
> Call Trace:
>  dev_attr_show+0x4d/0xc0
>  sysfs_kf_seq_show+0x159/0x280
>  kernfs_seq_show+0xc7/0x100
>  seq_read_iter+0x34e/0xa00
> 
> The sysfs file is the last resource created by net2280_probe(), just
> before usb_add_gadget(). Remove it immediately after usb_del_gadget()
> so teardown reverses registration order and active reads finish while
> the registers are still mapped. The same cleanup runs from done when
> usb_add_gadget() fails.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
> ---

Acked-by: Alan Stern <stern@rowland.harvard.edu>

>  drivers/usb/gadget/udc/net2280.c |    2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> Changes in v2:
> - Move device_remove_file() immediately after usb_del_gadget()
>   to reverse the probe order, as suggested by Alan Stern.
> 
> v1: https://lore.kernel.org/r/tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com
> 
> Tested on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_USB_NET2280=m,
> CONFIG_USB_GADGET_DEBUG_FILES=y and KASAN enabled.
> 
> The test ran as root in QEMU with a synthetic PCI device and a delay
> during teardown. Concurrent sysfs reads during unbind triggered the
> fault shown above in all four runs with the unmodified driver.
> The fault did not recur with the v2 patch applied.
> 
> Testing did not cover real NET2280 hardware, unprivileged access or
> teardown without the delay. A reproducer is available privately on
> request.
> 
> diff --git a/drivers/usb/gadget/udc/net2280.c b/drivers/usb/gadget/udc/net2280.c
> index 7c5f30cfd24d..a796c35aba6b 100644
> --- a/drivers/usb/gadget/udc/net2280.c
> +++ b/drivers/usb/gadget/udc/net2280.c
> @@ -3580,6 +3580,7 @@ static void net2280_remove(struct pci_dev *pdev)
>  
>  	if (dev->added)
>  		usb_del_gadget(&dev->gadget);
> +	device_remove_file(&pdev->dev, &dev_attr_registers);
>  
>  	BUG_ON(dev->driver);
>  
> @@ -3607,7 +3608,6 @@ static void net2280_remove(struct pci_dev *pdev)
>  				pci_resource_len(pdev, 0));
>  	if (dev->enabled)
>  		pci_disable_device(pdev);
> -	device_remove_file(&pdev->dev, &dev_attr_registers);
>  
>  	ep_info(dev, "unbind\n");
>  	usb_put_gadget(&dev->gadget);
> 
