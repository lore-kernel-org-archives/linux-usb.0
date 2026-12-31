Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691703;
	b=nN45GOIOEJ2L54JR/eJqAf6csQA4zvpktuLzoMrCUrRTTGcIUAGo1goGhjuOp2Y4YdJ7
	 M5b8RHl0JnXQKp/L0UahB29zwieBCAuStE1Yzi+RzlzZFDzUXDj1Wlija9BST1axt7EGO
	 gPmy2QIOfAeB4pNf8/4z6KDx58MYfbgPTk30EX1doozm6GnzYYbJ8tDQIzifZjpNWnWdu
	 jow2a2lr8RjunVtpOq9xxMONG0pvODU++eH04LpZZYOjCUf5Izr9QPUenUFUDzdVTZCht
	 ri5VaAtDSUOZXw2ptXuxks6o+GWh6tVdpiflgDamIGGwZUX783+LYNulgr+Ydnvvh+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
	b=OJBiiO8GX1y6R76kYZwSyx0m/9+NDzeAHBYndPTQ2QqhiCUgpC3NgrJDYMZuviqOpPVU
	 2M4ImNkY3tlY4S36FSWortNLTKDXU0LwRpK3N2xSGQ58ntzRrkKo54rkuiJLYPWJ83Usr
	 kxRH/k+sBoLRkPDcPtJR7cmcuKAXm/17DjMcsPSJ40k0KrwRrYHubSmNR9n6KRgslZVdV
	 eLX8ENe4BLzuGWIhFHg260u4lI78GFIna5AbhH4e+uW3UsY4BZgG3/gnZ+SdubptGQxaY
	 UQMI/2+eIqtiJgs3InlO8ZFBPscGmiKofCknIGMmmngBpsL9y+uS/GhJVQxgSaqb/Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWYztIlw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DB6606A683
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 04:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DB6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWYztIlw
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3be89e2dd94so53908061fa.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 20:35:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798691701; cv=none;
        d=google.com; s=arc-20260327;
        b=HeoGvQM9gLr9JHyScph7gMn7SKHhkJOfHqqYmedBejaRklF6ty+iX2Lo5MqHf81rap
         ffTlBJ9cOPmmgON6KrCJy8+9B9Ofb7pHF7+NSg7GYQxp88KISVthhqANG6EPzAmz0TWI
         br63Oci+W3PfVw4M5l01+o9DWOaBaiGsIPaNDIT/ymQWNSPSVHXqdhI4FR2On+V8As9F
         geQmhhDb/p3ipOMJH6GFOBAmcVb45V0oJaeBzn3EEOrO1gewZD/qHaUcAP0ATkaRDPZr
         3698ThoDuJetdZaamob+WooxJl7URptV7iEQvJkiwz8f2S9Huy9gQsKZDnoHWardGL8X
         toTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
        fh=5qw5UAo7JwpJ5oPMG+9HLdVEUOtJLJ+0/rduKSQqElw=;
        b=bsL+2GLpGb/T5aDgFrLERDHlrNPMJKD8VzSxZxeZQuyf3A/kY/HhE98AOecJWAUIRx
         GHdJupvOsKnHi8IjbmAX/qOZoGMZwP3kpMHrHxPX9imYCTbg8L3YNxgyinNGD9tIlSqX
         Gz1x77jLm9Eu3yiBM5WxW23f+znjpd5LfF6PmUG9q8rImH/lHIbJZM+3OJ63viTz1K8a
         Lp9pnwvBXm+NLDjUSmEr/IfXcRJHp7A3rW5nZNQsaowqshzP0b0NLJWHSV4PxA+m3PYo
         OzVX26HrNndTNvsct36sVAz0Xl5OsHUFAiM/lI2SOM+rDvYKZb/Y335wO3PTvj11CqSX
         3oTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798691701; x=1799296501; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
        b=iWYztIlwxcF6LNq4hw5ta6BM21/86ctZVK5zEmUpmcxn45mr/Ce3tBm3DUYWGCQvVk
         /vrHmTP05gV7F7tir+ZzarmTKRV9K9LKeAkgQR5j0qSFDMFruf8dYlyrau2VD/2TFi9/
         uJvnRgV7biK80db98ek097pokXiXGkrZdncwsIqJjnkl9Mt1VaCiHmEhw8cH68d/GicS
         4h476Wb2Bd7nDoQ72pdDQrBiJvlR+MyPkBxP1lEa5BMmz8Pw0x+k780A9UC8EVZX7kBx
         +vQG6U/3QYVBwQlVETyw0qOe2yyziL51FBWW9Xxb3PBviMzj/3FaN3nqGVCW69FKYVg0
         rDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691701; x=1799296501;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
        b=R5U0eI4dHgXDWwukVZMWzAzwSfWiFvQyFvj/mdtXR6Mn/hLkyUbcguHodIIPpfnhdg
         qz7o1i5kk8MOGMkHv8D0IMo52vlve8T2usQsCHZdKXWI+wZy27ntFyV6ntWt1GxEXGes
         DuLwYe09d/bvL7Y0z6R2Owy3mClRZyc1IlRRzOsIwhTdD2qqr0JTnQQTc3k0Fun/0tMa
         EvyXZR74m+F4J0UmXdZx57cX9YV0oJOTEGFIo3NDzN2QJipjdBaYq9pvCAbOucxZUt1A
         eyJlLtteqbA2ne6Ir6WKpJIUgl+HP6tHq2lX4FhO1um5tbY+jpklY+RveaZVp25VwYSy
         cNeg==
X-Forwarded-Encrypted: i=1; AL+hErGu/m+IQTAg24zFJhb1tfyStTzcEGFb7WCKvfzruXP0pYuMyJ65hZOWhqXwF//ObmD7wzwIrHiDVb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGry8Cl70VoYFjyJSvfheCK3c7bxzN9HR+ZAlP5t2iKwmJML0/k
	qe/vC6UlK34RgQaRHTtWhEDsSL4R+tXxLk6q7UPoxiNb3VBfBzDHzw9+/mdbYR2OpVJv4Bp6GAE
	J81YX+M6X4d6PJaK7JpJvpEVph+F3R2g=
X-Gm-Gg: AZFdTZfeRT5sSsezbDqalaFXLseP2IdM/ZoYbGP3ZCWqU2K6AATp9LXxHC6rFLc5YKM
	JksSZdZfMU+iwQTo4n6GGLMMJ3UhCOy/SqU2e9G+IcAZdH4LqUdcBD3RKQbnOwoSRfPfMxP8l/n
	imItnIHzT6fs0O/5VqguNB7pvHCDia45V6T9LI4vSE3RjJ5aEnLZd5IJ+bqxTL8FB2Pvv13yb5H
	sBG/Pc0r95AJCXSGC3ref1MYsUcbSccIMMEJ6GUu27aXe39hkrguIkZlfxqXSQzVTfsTrEAHiQR
	KljqXGGX+fF+lJgqBbS8GWjeY+SK9d+CYKCflMGSMPwLopLKFI9nogoVYtCfGbGyjefOwYMxagZ
	qr79D4OTyYa1paDBNjlc3UBprt8JPkkVHekvmy7Lcx7sBkzH+Ig+WnP+xwW0wHBO6tpLZV2+4l0
	RG5Q7P8b8ZBh7WOe1EBymF5Juo6qxpsB+WViwZgWiX7hqonO7EPA==
X-Received: by 2002:a05:6512:1309:b0:5c5:c4c4:c131 with SMTP id
 2adb3069b0e04-5c5c4c4c37dmr5269669e87.29.1798691700879; Wed, 30 Dec 2026
 20:35:00 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 23:35:00 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 23:33:27 -0500
From: Yaohan Li <shunsheng1218@gmail.com>
In-Reply-To: <97d0ffe6-a9b1-4e1d-9428-2ab5d4aebc4c@suse.com>
References: <20261222084816.1993819-1-shunsheng1218@gmail.com>
 <20261222084816.1993819-3-shunsheng1218@gmail.com> <97d0ffe6-a9b1-4e1d-9428-2ab5d4aebc4c@suse.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 23:35:00 -0500
X-Gm-Features: Aa3M54rs0VVyhPmjg5QLWpX9v8myQD7PxLUAPUOi9jXd3SjNxC5WlLkzPXGysuM
Message-ID: <CAGTEBTYmM_9gkYE=QALkb64eE2boT-Z3W6u+nkhGFSRrbiKvOQ@mail.gmail.com>
Subject: Re: [PATCH net v3 2/3] net: usb: usbnet: preserve EVENT_UNPLUG across usbnet_stop()
To: Oliver Neukum <oneukum@suse.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 11:02:27AM +0100, Oliver Neukum wrote:
> On 22.12.26 09:48, Yaohan Li wrote:
>
> > In addition, usbnet_open() does not reject opens once EVENT_UNPLUG is set,
> > usbnet_start_xmit() does not check usbnet_going_away() under dev->txq.lock
> > before submitting or anchoring a TX URB, intr_complete() does not check
> > usbnet_going_away() before invoking ->status() or resubmitting
> > dev->interrupt, and error-throttling in rx_complete()/tx_complete() (as
> > well as the rx_submit() error-retry branch) can arm dev->delay or queue
> > bh_work while the interface is closing or unplugging.
> Hi,
>
> thank you for checking this.
> usbnet is written under the assumption that unregister_netdev()
> would make further calls to open() impossible.
>
> I am sorry, but is this assumption wrong, or are we talking
> only about drivers like acq111?
> I am afraid that is a basic distinction we have to be clear
> about and also mention in the commit log.
>
> 	Regards
> 		Oliver

Hi Oliver,

Thank you for the review.  That assumption is right for the normal
netdev ndo_open() path: unregister_netdev() unlinks the device under
RTNL, and I have not found a FLAG_AVOID_UNLINK_URBS-specific exception
that would allow ndo_open() after unregister_netdev() returns.

The usbnet_going_away() check I added to usbnet_open() was only looking
at the pre-unregister window between usbnet_mark_going_away() and
unregister_netdev() taking RTNL.  Bundling that check (along with the
extra checks in usbnet_start_xmit(), intr_complete(), rx_submit(), and
rx_complete()/tx_complete()) into v3 2/3 made the patch much broader
than preserving EVENT_UNPLUG across usbnet_stop() and blurred the
distinction you pointed out.

For v4, I plan to strip those bundled checks out of patch 2 so it only
preserves EVENT_UNPLUG in usbnet_stop() via set_mask_bits(&dev->flags,
~BIT(EVENT_UNPLUG), 0), and to state clearly in each commit log whether
a change applies to generic usbnet lifecycle state or specifically to
FLAG_AVOID_UNLINK_URBS drivers (aqc111 and the AX88179A-family driver in
ax88179a_devices.c):

- Generic usbnet state:
  1. usbnet_stop() clearing EVENT_UNPLUG via dev->flags = 0 when called
     from unregister_netdev() on an up interface.
  2. Terminal shutdown of usbnet's own timer and work items
     (dev->delay, dev->kevent, dev->bh_work) in usbnet_disconnect()
     before freeing the netdev (for example using one-way shutdown/
     disable APIs on final disconnect rather than open/stop-time
     cancellation loops, while keeping unregister_netdev(net) as-is).

- FLAG_AVOID_UNLINK_URBS-specific behavior (and its interaction with
  shared queue-draining helpers):
  1. Skipping netdev_reset_queue() in usbnet_stop() and usbnet_open()
     when URBs are intentionally kept alive across normal ifdown (v3
     1/3), avoiding the dql_completed() BUG_ON when those TX URBs later
     complete.
  2. Handling skbs left on dev->done after a normal usbnet_stop()
     cancels dev->bh_work without unlinking URBs, while documenting any
     effect on shared helpers such as usbnet_terminate_urbs() (also
     used by usbnet_suspend()) separately from driver-specific stop
     behavior.

Before I finalize the v4 split and re-run verification, does separating
the generic flag/disconnect teardown changes from the
FLAG_AVOID_UNLINK_URBS queue-accounting and drain changes along these
lines match what you would like to see?

Best regards,
Yaohan Li
