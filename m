Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979688;
	b=t8mCfsolsqhcL4+UmhrWYfCFqCG8jBMAxnGW3u2uUgnyxLY05UU6k65liAVN34bSFbqd
	 OtM9hbMFipI7sJkH+E+gCnjq4P4NacazwVuWeG3hiuCJuWJeNLUidpMxp0U4Zy1c/q5vc
	 NWq4uawsiMSMmSRFrTuHyJJ/JsMvpH1OC+IKr01kxPJPy4VCyTZLiPY0ZEefb5WulNg1Y
	 DwkmDOHoGNRAUMK30F+VHeLd7tB7hq6mfm3WEfQLdBEk8LjtcMb5PMvrrL7jRf+Ra4xgI
	 jhCPeLllIjmY04w54HqW0Hg9eXHUhlKwJiFTXZqCSsbtgVAcXDsI1oE0cOJRMGrGe7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=soo+uQeuYJ69K8Pn6RGnmCgd50sEQ15VuI+/lw00iE8=;
	b=ZV3J6ddd1pSseQiJ/IoZ76mcgIT4S4Yh5MgRMyjSRQ30UKkSsCDHDzZoJOvr1O6gYRu5
	 s85ytNh3LsW6S257MdPMdpCSSf04oiXSILCAtCzpmEZNpnu8qaw04zxUMtIi/efvaEVCT
	 S+vVGul/JeycD9Gkhsg9C3fg1z2yDgaS3/QUxijND/VGhevKs8SFbbJah07t+EazwYFcp
	 vxt1WhrlhV/N7ggU1NI/zw59zY8iCKtkQCX++OOu2gGpYqcSyupLqnH7AlFUaiTHomBK1
	 KgPwuNYNjcu6jtUHYZtaJHITPGK5nagnBgw6L89sPYQCAhULDsysgw2jyWfKSglebnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Y+QXZhNa;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA643606A685
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA643606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Y+QXZhNa
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a574bffso120457466b.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796979685; x=1797584485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soo+uQeuYJ69K8Pn6RGnmCgd50sEQ15VuI+/lw00iE8=;
        b=Y+QXZhNaqxDjegX/wYobmYtS7qKq4Gzjrt+jNE43OHReruSIQx33KGswUAUKdcnNYx
         7mEiIZyX3dsGrS9OOvn1mafLJVXhrKSBkjh4hJ+WFFBhrspysFF8+gw/9PdYyRRvzpAp
         Z2QMJiqKg9Up4Gk0MP0RJR9qcxgdGk2na1kINEevExKxngFYi+37ZK7ESFv3EhNkjeZo
         NtqihQpqBuXFoxYfHCjgnN3aMqPOwIVptaFjG2dshQzVfe7HI2UuEwgtuN0XLFzMbsvU
         +mOlTSRC3tNWEBTgKcnti8X6ib3N+d/RHHOC+m9mE/MCXRTMcoRM+EryQtyKTkZz2AwQ
         QCuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979685; x=1797584485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soo+uQeuYJ69K8Pn6RGnmCgd50sEQ15VuI+/lw00iE8=;
        b=ODCq1COFniHu4VlAetbb4TX5bWdKd5MPDMYh2I4jHUdEWAwyfAPQdu6cTp0Z0Ctuow
         gwOQte9NyLGTqhs+oPEBIJnGdZrrzXBTU1DIXGGS5xrKBcnerFLfLVxCp7ZGJjPl10qz
         gsMM5gME8qfd5IGnoXO3dkEppavOmbonUuo50e13zL35U/NaKoaz0yoV4xvwGllDLbDi
         lADGzcfDG0rRmrlqWBYrMuKsOIi7+ZlxW8D3QiER6EslY3nGKdlJ6vUW4UCDnDrhoxaR
         Srx9dyJJVu03H2BP5GK3wW2x7LVefmYkchVLuK4pHj86uTl+zfqai3iq2GSP8epzbuUV
         o/2w==
X-Gm-Message-State: AB4q+uFf7u2rOHY52MmyQtHcqzusBHT8JviKkTNefaJ1K9swSpbiBdZ6
	Egjui3egF5nn5OGTEZZZTOAEHgJLtZkWyeJhiJ3kqz+dGnolsf+lvFD1Qw/FVnAuMvk=
X-Gm-Gg: AZFdTZcJsboScliyMKOVnSIR5DFoObG3DBcfvV83euGEAJyV+8boNuOo0Kq2fj6/Xnp
	8ZWqOXlopGBw4UTz765mDKJj/MJPFle/A4AUIjpJ3244nH8GiImHxvgUCuQK5Cb1MOgeUhgvxu4
	uVEX+ahxAxhjbVj+ZMucBKCfcHlE22qVCRlIkTY0GPCLfhHdovYawVFCTeWUEXuPpMYhuyrsjhj
	8050l3HJeuUB60oLl2kDBTsL47Oj4gda5iMgXQJPrC96bgmO3mN+ktz93JTrhmsGr76eo/wG0FH
	YvI1lHGra1Isi8iPNiOD+Jktl5XiS4S+iESBadLMaP+9WXUwvBmKIGr0WZZdEAENvSswySmGoN+
	H1dFZjdlUBpokVu/Am8Jgv3JlxOJgHjMv9CwlzHZx29siBTr+eB/Tp+z7rbXk6dj53uHBOqN6LE
	/51Arserk/CavDxHgyBRbEKmTJoo12NiPfrH+alelC/uryN75V7sBxDnDdZQ24D/8FImt5r/SaF
	2X00hld8Ju5ErhrgfDLhvSkdnMwdina6an9hVcAZeAxfGZ0jp8HG8SxarIuKgzA4W58jk2+uIAE
	QaMounBL3PaM8Gu3JjHofM8BL74iC27KSDPh9r4izaEJCM75wDomFZ6LA5NmQKh0850Edg==
X-Received: by 2002:a17:906:9fd0:b0:c55:47e4:686f with SMTP id a640c23a62f3a-c55d10f3623mr118337366b.12.1796979685081;
        Fri, 11 Dec 2026 01:01:25 -0800 (PST)
Received: from ?IPV6:2001:a61:13af:5e01:a8c9:ea37:9a79:710? ([2001:a61:13af:5e01:a8c9:ea37:9a79:710])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm4365246f8f.12.2026.12.11.01.01.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:01:24 -0800 (PST)
Message-ID: <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
Date: Fri, 11 Dec 2026 10:01:24 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
To: Chinmay Singhania <chinmay.singhania@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261210164524.16269-1-chinmay.singhania@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261210164524.16269-1-chinmay.singhania@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10.12.26 17:45, Chinmay Singhania wrote:

Hi,

I appreciate what you are doing. But I am sorry, a few issues
remaining. Let me comment inline.
  
> diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
> index 6281b18..ce81a0a 100644
> --- a/drivers/usb/class/cdc-acm.c
> +++ b/drivers/usb/class/cdc-acm.c
> @@ -606,10 +606,26 @@ static void acm_write_bulk(struct urb *urb)
>   			status);
>   
>   	spin_lock_irqsave(&acm->write_lock, flags);
> -	acm_write_done(acm, wb);
> +	wb->use = false;
> +	acm->transmitting--;
> +	/*
> +	 * Transfer the write URB's autopm reference to EVENT_TTY_WAKEUP so the
> +	 * device cannot autosuspend before acm_wakeup_work() runs.
> +	 */
> +	if (test_and_set_bit(EVENT_TTY_WAKEUP, &acm->flags))
> +		usb_autopm_put_interface_async(acm->control);

This will either block autosuspend ...

>   	spin_unlock_irqrestore(&acm->write_lock, flags);
> -	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
> -	schedule_delayed_work(&acm->dwork, 0);
> +	schedule_work(&acm->wakeup_work);
> +}
> +

[..]

>   
> @@ -1679,7 +1696,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
>   
>   	spin_lock_irq(&acm->write_lock);
>   	if (PMSG_IS_AUTO(message)) {
> -		if (acm->transmitting) {
> +		if (acm->transmitting || test_bit(EVENT_TTY_WAKEUP, &acm->flags)) {

... or this test can ever trigger.
I like caution, but we need to be consistent.

>   			spin_unlock_irq(&acm->write_lock);
>   			return -EBUSY;
>   		}

> @@ -1710,6 +1728,13 @@ static int acm_resume(struct usb_interface *intf)
>   
>   	acm_unpoison_urbs(acm);
>   
> +	if (tty_port_initialized(&acm->port)) {
> +		if (test_bit(EVENT_TTY_WAKEUP, &acm->flags))
> +			schedule_work(&acm->wakeup_work);
> +	} else if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
> +		usb_autopm_put_interface_async(acm->control);
> +	}

This would be much less complicated, if we handled just the autosuspend
case with -EBUSY and forewent the manipulation of the PM counters.
The race should be rare. It needs to be handled correctly, not
efficiently.

	Regards
		Oliver

