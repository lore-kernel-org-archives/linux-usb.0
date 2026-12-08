Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796757804;
	b=nfhNSpM8XEeIqauhTLnw+gG3w5lw0RdNXIbDCAEF78XMHDkjK/KLN6MCdq4Bm5jF0VqX
	 pjRsJ65gzsSBZOUCUoFqosK1v04eo7ryh1IV9tgVa5UOvK5y8ZeZKR4cEOUx5oaprNDCC
	 4DGy0QlAlfRQpBtk5FzOtsaMGxebjfIFG50zUxkItCEK6qHAYEuoxMeuoAVHDcbTUyvXH
	 c9emmE4a/Xx/nskqaTj20W1Gz7GvxWaBj+V+Cs/gg3vGXrggFInEFUVrCEFzTCv2P2ZIF
	 z0xR7VY2w38fnVyzMqjtPsoGUYURrEGLrQ1YIQdzSI7WAEbsU1VuZDQUakXg5elBF4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5XwUi2D4nrlTKh2Kn1q+qKDiNoMMCKBQw++H430oZaA=;
	b=0TdK6ekWN4rwP3O1/59Ek4bmVgwIOgm9I7Y8JiBiOf6xKJ2R2AfnqzRI9yINKlo4PhVn
	 P/Fs8lgERJMAqCaFp5/+rA3brqm7LkkABjhmdFG7NaEA+x+W+m8wNzo0i1dm33vb1rSdf
	 qRSRgOnnbe7pvCIlvPlwg/CBVOJoPkqb0Si+DxfZYn+RkM53+bLqlPCkvFVMwpb10ywck
	 u6pJfHlxwXQ+RKAl65SKV9vL+Nspk6MTK3DnWTDfyltPKrn0W2AEafkLW+b6bg/Zkm7Ee
	 nVz8rtmwWn4qsOVXynGs2Al7uVoR3F/r6YruUEXVRvQcZYpD54DYIyepxDzsdnb7AQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TIm9T/gn";
	arc=fail smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A8C606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 19:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A8C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIm9T/gn
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e717f7c9fso1130921cf.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 11:23:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796757803; cv=none;
        d=google.com; s=arc-20260327;
        b=iFjbGnFa8YaLA70vd2keiSYn4/IJ5/E3aNAyPJWQlAPGWbTgM2+IL1iROkWWeW9T+e
         shzQnWG+vcWrrciwP/Px+rg4mx1Hm+ooOIN8UqCCYwpd2AIkweTnjjgjlE2vmT3sM8V5
         s4iBJCnxQzwAifdzOJD+guUgF3NSkYt3ltrYn7XV+mKpNZs5ZM3STm52IzIeDfUWwFjb
         GPkzyEQw60n4jvq/+twXdNF7bOC+rZ2ChjU+WDgAzBlt25gVBmbj8zRAYqZgvqjFVaK9
         2lUl65COGEv1bEwgwZ9FwUcqSwbSlP7IKLLOa9LPZtsDuTSemdJs+l7UFEE0XSrbvi8/
         lTtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5XwUi2D4nrlTKh2Kn1q+qKDiNoMMCKBQw++H430oZaA=;
        fh=F7m9pEd3sPKhymm6i1X+D9BofO5U96wewfSfhNxczJU=;
        b=arOREZqsTUCb5sl7qjnsqvPLOVfH0ku/F8uIJQJPgkDrU/vf2p06EfxrV5w9U49GHW
         sXHiZD9m/DFPRamRxoc3Oqi5fwC70lFGiHeZAMWX7vijBWSVj1B85TFjlRYQeceA8DX2
         vzmNCCpI5c17avAbnYeM/Js71RqHcdBCjcOMx6J6waBy68VVivGOIcJSEsTIYFcy3jfU
         WigvG2XCCTlgIJrXAxvEmwA0TCMbQ8+GjDjOBIvQpXyxecCAvUsVadWJDlgnP/QJLBHv
         IsGEca033mdd7Kuskwk+nxeLr4BLrO3XAB170vsF4s6y3gugsxK5f2mrlF3/ldGyIfH2
         iBpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757803; x=1797362603; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5XwUi2D4nrlTKh2Kn1q+qKDiNoMMCKBQw++H430oZaA=;
        b=TIm9T/gnD8JyBk+tEWJoGe0N1m7oUvkv+w6cyR9z4BLEI1Ay88p0MOR5Ux1VDYVnn1
         8YXbTam/suYxcqPtFlrV+Lk0gZuZJj5sc9YR49jbcYOmDToL/VysvlymMnAkWF8IuhRl
         9a/Pbf+I95LQCQbTvihzjGlKVkUNGQHz8xTD/mOG990K9W9GCMxeReyje3qoqlYnDkoO
         UVqbpfYloKmQo6xbkDKs2OWR/vgvR1+gSdQpQD78KHq3KZteqg7/HfrkRMCfSGDZgyWX
         Z39oqjLo4zlRZUBn/h5oFUghyaxlscxkArBBo65AGjXjL463G/ToIj3lGEVEQR5pQozg
         Ek3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757803; x=1797362603;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5XwUi2D4nrlTKh2Kn1q+qKDiNoMMCKBQw++H430oZaA=;
        b=AuAr3oPEmjxrYt5l+L6pL38CRN7TUcCpHd44vmBLWZHh1/9hUJb3h776UV79EGjzK0
         xZZOMm2kkNSvKIOIl7U7ZztAdWP+Te02hoKvA0/ATbg55yL+Doi425TdQV9jZ1Z+MfYF
         otucwidmHqwlxNIS0SFVVfpjY4D0BZNs99osuakcIthzXpcwJaTXnqu2/S7LkWRjUg2V
         Og5dZuzigGhLEkum2yy3eujSr7gejgleYKLPKc6zKplSgv4VILUOWv7sxyVgEKj60f8X
         ai9UCmjGFPE39o/URQzqm6eBsxAQYlkfbYoASMxloF5Yxk0v8IygDIxSU0Xcb4OvWPGZ
         03Yg==
X-Forwarded-Encrypted: i=1; AL+hErFnIXRbPa2cV2CTrRvPtwQAKz8E9k3lu2a2wbsX3MeW8Pl5WHSZmMlqtd2Lgel4/9GsKo4qxi90/SQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+p+2NrBF328PS2Z/zUQpS6Bnf4gfFN7SQcBY/xL+n5GMrFV3mq
	rWrgYjiyi40iUuCMhIip1htQGwnzgVoWIOXI8YCA0Ti5gn8IDW5HKpsM8NiTsJHwQSihcV6VBZm
	YnqU3NrMC7DpI1xujqX7F90j5RkHHckA=
X-Gm-Gg: AZFdTZcMpi1OQl/mu2RjKF1HSPl6es6v35BtNM3WPi/kHU6abU2Ch6oK/BUYrLqXWAn
	4IW8raXMO5wiCblmLPlX1EBMBU5LnzMRMqCr1CqjyKHumwBDaBKbQNqOh2ZkNATy1rQLKTGJVXi
	kHKmMWuhIXxp4sYEs6ixEkUwy0s/sYe9wnQqfLq7gJ4m8t381BNYMpsUwGvAJ1TU5aGsGcKNTqU
	4UxRvp97wLCKpoXzbe9v1tAoPncMhZAF5/NLxp7dnOmwHhnT2/G0moLze0zsVcjatjcIO7QcWtU
	3Sb8iFG0h24iofEStK88IaAYIicVrfmGxxWzVpR96yPr3kHBfZpoitJOaiEb/KyzqNVQk+FyIyI
	zaCYXWZn0BWgK6oR7lcstojY2VhZQHRxo+7pJ7ftQTjy7T10AiLoqtSVkihZHW/47qmp6TQ62vh
	agLk5coeMNlf6HLfv4311xC8rlDKo+SQwi1n8w0HzaJHHjZL2x9cb4p0c90/NMc4//8PO/gphGw
	64qzqhtLfG7D2hXO37Rc82YRrS/D/8wWTUH
X-Received: by 2002:a05:622a:1f0e:b0:55d:36a7:81c2 with SMTP id
 d75a77b69052e-55e7d8cac11mr1533001cf.5.1796757803212; Tue, 08 Dec 2026
 11:23:23 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208160626.17200-1-ms1qaz@gmail.com> <20261208160626.17200-2-ms1qaz@gmail.com>
 <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
 <CAJVRaEUaMBCnxB2zFup-siSjEW4eOLvznLZeXOHDe1q7K7F8tQ@mail.gmail.com> <d4ef5b8b-726b-4ad4-94a6-3d93ffc120ac@rowland.harvard.edu>
In-Reply-To: <d4ef5b8b-726b-4ad4-94a6-3d93ffc120ac@rowland.harvard.edu>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Tue, 8 Dec 2026 20:23:10 +0100
X-Gm-Features: Aa3M54pOWNSBvVA6CygC5Riz0EBRwwEHmQyH0SMN2tEhMlvcSYr9UMSX-xB_Cro
Message-ID: <CAJVRaEXtBKMq=QjiYNGXmLP7WBeFzu-p_UTu9gYcitQWs301bQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 11:41:16AM -0500, Alan Stern wrote:
> If that is the typical pattern, you could add an argument to specify
> which URB in the array was submitted most recently.  Then unlink them
> in reverse order, starting with that entry and going down to 0, then
> starting from the end and going back to the specified entry + 1.

It is the pattern while data keeps coming, but not after a throttle:
both drivers then resubmit the free urbs in array order
(usb_serial_generic_submit_read_urbs() and acm_submit_read_urbs()), so
if the free ones wrap around the end of the array, the most recent
submission no longer gives the order. Both drivers would also have to
start tracking that index.

As it only matters for cdc-acm, only on close, suspend and disconnect,
and only during the unlink loop, I'd rather keep the plain reverse
order and say in the kernel-doc that it is exact only if the urbs were
submitted in array order. Would that be acceptable to you?

Mateusz
