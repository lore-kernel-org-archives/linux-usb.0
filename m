Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796802039;
	b=gTj1f4P9WeeMa71nkQsu9/oueOML5AEdFYDrtghBVYajq6iKSFMs2N9yJHUjA1HAyD8i
	 N/2h/0raB3arIAd+7LZagzX4us7l6QUUBfobYQA2iDhzIVb/0Pk8XtEVc1EiWtCWo6nud
	 5J0DzHTItCYv1moabm7XubWYuatlVCHm/5Yd/3MHdpLheqFHZLjArKxdH3bhcIxkzwayl
	 mEAJ1QeszyBXY58zKx5R4DBvtqDgK4bHtftxg+mJD8JdXUGcxiLsy6+CJHG03JTAxWmfK
	 a5rnBX0EIHWPUSH+TdjpJh4d3W52S134WqhNH9RIQzLAE74/9Pd7MDHeqrXmB7gAxMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6NpuwVX+0kd4dG2I6Ji7QnQOn3xgwSDTDN71CNnhgRM=;
	b=c7zyi1/zV6vmG/alMSRy2tw7sYg9K/pUBu8svW0vWrMDy0V5jZzQtdn6d1OX6ghML/wy
	 aVLKjctVx67GYOuvVIVFqWFMGlI6p0hxngF30TxnbrFzZya5N60RgTfIpDrFHui1aHuXo
	 tvUk0cKT6qydmY+aYEge7us1A2Oy6PV5OETSOgb7ST+1DZTkr7pZGHa12oNxFNYNg+Krk
	 O6SR4EcSdT+Qs7YkYcp+7lrTg0EpVGyZFn/iAnzctH6S7IEnFD/bg2MBIulBEnzuCjZZ2
	 1xh9g/OhNkxc+DAWZfwjCsA0QqS2ip66oSBRHm726KlRjJLOoKi8pVIc/hQi7qV5J0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=g94LW3CZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB8C606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=g94LW3CZ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so464477a12.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 23:40:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796802036; cv=none;
        d=google.com; s=arc-20260327;
        b=I1aCKhuCAwjsNByv/mg/jWLjuplCkvYCBpPEXm3Y9t8DY7RXDzzzx2hgc2+y9aO5r8
         L46LHjlwjxHa01LQBu/O2IhR5mShWUlNt5RUL7O69oyLgu3KsJNxlvBSEwId/mJ1sbRA
         333fji7qKA4huX+92sjzSh3rZwQzzP0uabtqRbaT2U19Jln+d8EifyqZm6XaYdfyjTCV
         SG8zO/TAu6guBJG1D1G1FXmZQTnQH7jp425Da92j1KFMkTlXglIpHJfqF9Us0uwaEi/l
         op2GqmjZNv5kamyrHbJJ0snPDn1N+MFmBt0hR4/wUyuLcSgAaW5QPLnRJTcX/j56NhOE
         JHBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6NpuwVX+0kd4dG2I6Ji7QnQOn3xgwSDTDN71CNnhgRM=;
        fh=pr73OQrIr3f4fxFDSUeBvmIpjvFabd8E/NKoQ+pTaMc=;
        b=fEF+u5KVlyvfzf6P6YjA8lK1l6WugID1EGI3kIfy01ksVb/w/BdcLGMLxsdIL9g10f
         yWZBMTlpUHWtKIaeh3ucdQXTwcQIjwoAfkopqRk6n9LdEzcDCEX2chTC7CzFRR74dYkx
         8XrB+/7vHb68Hb/Rr9JI5W7w7s8s0wKc6ouznO7dljYFo2lrySHHGiH5YpiQ4g9zOBJG
         FyvvvRYFsAciAJxKhfmv8cUSanZwP2wmGFy/G8mun7oaRoyFPIXZwx7tMNfI9Pyr6kKR
         JUM4EqYqEYoH3Nhkdm3P8+1feeWabKjxb56H1jAD+epDGKqWiI/GmUTWf2Nbp9ygWSzs
         yn1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796802036; x=1797406836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6NpuwVX+0kd4dG2I6Ji7QnQOn3xgwSDTDN71CNnhgRM=;
        b=g94LW3CZvmMOh/Us2YrFmELOT0sDSBhm/7J0D3FA2KbO8VOaP7V76PCYmdHMGSBEWW
         osg8bMgmTyHsxf62UWLYRUBnYAH5J6mRdi0osZhixxp0EGIGm3NbI8jfltouG08fOx1M
         2Qi+XZ3Mv1HK5VLlhY4cyYBv8rPfKHD8X25iU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802036; x=1797406836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6NpuwVX+0kd4dG2I6Ji7QnQOn3xgwSDTDN71CNnhgRM=;
        b=a4gQMKt6ysrjVV7vK7k8Fh5gIJMEJ9E5v+OSWQckL44BL9SROSKLYOy4WviPzzs7od
         bj0gfvMtpKwoRucyCR5kcCUIbm80MpkbIQHiSlBNmhcfL1pgPvlLGxIW4a0ZE1coePnz
         8O2li0JWpjM8t2kJ1FtBkRPKfgk2W+MAHeO4guixdHxATwxs9mIsl/SiE3eXy2v5Jj7K
         H+6Tpq1Gq2jZWNRtrpw4qmmkbiAPAGF1rByOi5lO1KsNvnrZoXWBj4IhRTs5BR+KSIpT
         S58EFnYxzEmtYNwK9MsZweTNpLo+gKN0YkPJsYJhz8g0s8gkYc9kkxD9ZEK9HB4SspQN
         Crvw==
X-Forwarded-Encrypted: i=1; AL+hErHzlUHSXSyZwVJIAnxIDFR4vZYqi3ZjZ6fxji5g9tZtNlWxfztlg0Z6OXWcApdYl7qc97n84IcIqj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1LG67dZcYwg/0EfnILOsXqcim5VUSmH4M19wmdq/OtEG3ERto
	06/henCMH2UFAbQOVUtFoNvFrq2UcwvXwMFsxBAvQ8Y3oCIsZ0Ezf/w93VOx4lpwz8nY5htfnR3
	cDrKt3KISjZpiDctc9GfPVc9Z3ht8BkxV9na6j32PlFXNqzo8bxomF8moBwlI
X-Gm-Gg: AZFdTZeJdUCs69RTGUCQ6UdQLuzev4Guyn2yjAk7pmndUq4Kg4zdzAi6ORWjSKFJJ7a
	ZsvqrxivjoF22Yly2c0JcJw+BbE/Dz+edL7a3CLdO9gPSuhza4SM8kvbmbic6KWLWf1+hi7BWem
	rKEMOrp+Wwoxs7C8N9NSSjgOdYy75VJnj3h4NMc4bpo71+j2vWpx4McO06HORAR/QhReoyHwe2K
	mZgeVeSh7y0N+aZy8CvFLXFbZMkVOhxsDGGoP8NIi46P2OIRBaaAD+uti7tbceINnoi+u+AdqRg
	1G8j1Cop1MlDOsthBLB1J25ALCUv9Eb0ciejW19bIBfetgmbgjWa+B4N0jGX1NS/iy3cpoox2JV
	Fb0vLcSEPlzW9cOAUlFZleTwuLyBZVaK9oHu3ipyt+2rl68MAOhGQLRC1dR3nq6m3waCwHVcdi5
	X8tf7ZsT4P+8UcZBEcVL3XjS769XtGGcnH2LHC9OqoAf+mNOEo+s4dKxGf
X-Received: by 2002:a05:6402:1cc2:b0:6bc:772e:d293 with SMTP id
 4fb4d7f45d1cf-6be65fc0b47mr1028000a12.28.1796802036263; Tue, 08 Dec 2026
 23:40:36 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208171242.443879-1-piyus@iiitd.ac.in> <3e6637ff-2fe5-426e-9278-88b30054e9e4@linuxfoundation.org>
In-Reply-To: <3e6637ff-2fe5-426e-9278-88b30054e9e4@linuxfoundation.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Wed, 9 Dec 2026 13:10:24 +0530
X-Gm-Features: Aa3M54oYlSz6WHmxjvY2QZD3NYakcGJ3UZtlEAyjYk4kWRQ-4d2YvCjhtMhzDWA
Message-ID: <CADq=QSzNfYCNxjpraAdJRi2-_0AAH-sy0MjJbPmChZC2+QsU+A@mail.gmail.com>
Subject: Re: [PATCH] usbip: reject a negative actual_length in RET_SUBMIT
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	Hongren Zheng <i@zenithal.me>, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shuah,

Thanks for the reviews! Our understanding is that actual_length
represents the length of a message coming from a potentially malicious
server whose USB device is attached to a victim client. The victim
machine checks that actual_length is not greater than
transfer_buffer_length to prevent memory corruption.

However, in usbip_recv_xbuff, if usb_pipeout(urb->pipe) returns true,
the size > urb->transfer_buffer_length check is skipped, the routine
returns 0, and urb->status remains zero. vhci_recv_ret_submit then
calls usb_hcd_giveback_urb, which in turn calls
__usb_hcd_giveback_urb. Inside __usb_hcd_giveback_urb, the following
check is skipped because actual_length is greater than
transfer_buffer_length:

if (unlikely((urb->transfer_flags & URB_SHORT_NOT_OK) &&
   urb->actual_length < urb->transfer_buffer_length &&
   !status))
       status =3D -EREMOTEIO;

We believe an unconditional check at the top of
__usb_hcd_giveback_urb() could also work:

if (unlikely(urb->actual_length > urb->transfer_buffer_length && !status)) =
{
    urb->actual_length =3D 0;
    status =3D -EOVERFLOW;
}

Our v2 patch adds a check before usb_pipeout so the status can be set
to -EPROTO in the caller. We structured v2 this way because the length
check already exists in the code, and we have verified that our
reproducer no longer works with this patch applied. Please let me know
if this sounds OK to you.

Best,
Piyus

On Wed, Dec 9, 2026 at 2:08=E2=80=AFAM Shuah Khan <skhan@linuxfoundation.or=
g> wrote:
>
> On 12/8/26 10:12, Piyus Kedia wrote:
> > usbip_pack_ret_submit() copies actual_length from the server's
> > RET_SUBMIT into the URB.  usbip_recv_xbuff() rejects a value larger
> > than transfer_buffer_length, but a negative one takes the "no need to
> > recv xbuff" return, so vhci_recv_ret_submit() gives the URB back with
> > status 0 and that length.  With a server that answers cdc-wdm's
> > GET_ENCAPSULATED_RESPONSE with actual_length -16:
> >
> >    BUG: KASAN: out-of-bounds in wdm_in_callback+0x302/0x560
> >    Read of size 18446744073709551600 at addr ffff88802709e800
> >     wdm_in_callback (drivers/usb/class/cdc-wdm.c:227)
> >     __usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1657)
> >     usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1741)
> >     vhci_recv_ret_submit (drivers/usb/usbip/vhci_rx.c:108)
> >     vhci_rx_loop (drivers/usb/usbip/vhci_rx.c:266)
> >
> > usbfs uses the length as well.  With usbfs_snoop set, snoop_urb_data()
> > dumps past the buffer.  usbfs splits a 16448-byte bulk URB on vhci_hcd
> > into a 16384- and a 64-byte buffer, and USBDEVFS_REAPURB then copies
> > 16384 bytes from the 64-byte one to user space.
> >
> > Reject a negative actual_length like a too large one: the URB then
> > completes with -EPROTO and no data, and the connection is shut down.
>
> Sure, but is this the right place to check the condition? Investigate
> further to find the right place for this check.
>
> Also, please describe the problem in your own words to tell me that
> you understood the problem and the fix you are proposing.
>
> thanks,
> -- Shuah
