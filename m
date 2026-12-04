Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410020;
	b=dGRBGHqM3FUjMFOygdYfKobcgNKmT0F414T8+jx849kkLCn5Y2WyRIMCwJIwsWDvafij
	 sTkisnpixembFPH1HRFJxunwbA4uE7h8T0FAcP/xmoQ49oI58cey9RLm4+3jqTqe2Qy7w
	 qAa3xS41CEr3caMLrC/PWWTSmgTnt/q6w6RoOGedXyOEdFxVbB/Q3dVCpvy4FRKJpmQ0g
	 P9k8j5KkZs151+6pb8CFm4CIrZzRHga2/HpNRIUOUNRvJk29Elghi6/ySAVHXdpyjxTlx
	 sM/9X8vo+96cDolXojsrG7kUJN/zwrY7wuRn3eq6x3MQBM+U2Z+LnQ5imeJGekmPqyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tB3VN5a+JuxumH9tXLszLXaNmUvB9KN3pEt7iUvvrfY=;
	b=ZvrQ6E1uuafEkI1vqCYv8yv/dzQuTXD35uFGaV0upwcGvXPB9wXwBbl2LUpNogaykIoV
	 Bo6yRseMXmUMExss4eADUfUz25/ykDlZRieJgUzgbstAobKHJFqGOutfQAwo93BBz4BEn
	 e/BKJJg+/9cTGjgsbPhkyItRpUrwqiZzOngc0Upn5e5RgEfxdCURcnW8lkwFbK9Mvlj2c
	 LLmhjwk7Xf5izlYo5aC7RPavCEw5Q7GA/+/Q7qIA9rJNP59TvtBmiNpccGHKT90V8sGm3
	 GkJqOlIAERjRe03UtWIMRiwwOFr42RgM3G1fIOO6Gt8qQWjfsZqFIy5SGsZVyS6jLHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7xs8hvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC46606A32C
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 18:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC46606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7xs8hvA
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso942627e87.3
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 10:46:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410018; cv=none;
        d=google.com; s=arc-20260327;
        b=Czm3Xn6C+5N9STRZJsfJSpPHuwRsm8GIckQQJGllxUQG496f2kodiQZmnOto71L8Sw
         vchChUiwjz0JuMuqnkcOseAPbyqimxzF/BTXPyyYrZRS6pDz8Z0dZGlYM+yZ0J3MdcGx
         7+N+dhFdvRUZdqIriTb188umm2njYOdmJ8U3RmvHOm+QLqNAjiwe1pSjLuk0/315fsdA
         jpvu7TqOKRLeJoonJLUsGJtI46cwSMVkUhNQoflHpKYFhbMK41G9Y0/JLeKUgLE+sxHg
         ElIjfhcIO1xQZiJvNI8Ys3ZZpuE4wiPdd/24u/YdWgBOpqu6nMIoaJ4eMRO2a4g7KBdu
         mo5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tB3VN5a+JuxumH9tXLszLXaNmUvB9KN3pEt7iUvvrfY=;
        fh=yPy3UGdPImDTFDKVV3B1BK9xUVCvlCR+3ktEZ0USlYw=;
        b=Xtl1PljWVAT7ZYaIRWx2eBHQIOdrpSCwJY88wm2AIiqWYKhDoexW+QqZLSUA7S3jKU
         I9xrIsiDlClOwLh70AW1M19kWf/KqPKqvm5DFwfvJa1g+yfVaVJqrEyMlZ87ZTkVRyY9
         yO0t9OW78matNb3N972T++6FszJ6jhXO6/8hNPmJqtntjnG3yKVFgC8ZFPnJGpJPgO4w
         iUjHfP+0k3OKaNuFR1y+LDwUn5QAw2hcMbijpHElJx7wpVlzTsV8s0z9ewCAsh8wjDNJ
         Q8v08j5DnWHXAcL2lyrWtPUvxfXT4U+ZNTJBEbQZFXwakpNGNl1jzuEp59E76/Bmnfw0
         od4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410018; x=1797014818; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB3VN5a+JuxumH9tXLszLXaNmUvB9KN3pEt7iUvvrfY=;
        b=H7xs8hvALhtWKFPrDr+7Jjtw1ETEzcVdbaBMLsPYlx8pijZdbhoXBBC323+R0r1nwm
         1nOdmeuCchDho0bFfyc/KCCmvra1koI1D+GspY63mxm21tH51jw4+AwNFBDCaygsftKc
         NwmX62A6lXLkLA8wNLZ0hPajI+1VPWSnoYLNCW4bdSSQkSjz/ssF9GMYmkH2mPC0c/5d
         RAmopaMppYqs+1odY/IBr5NcSCcIZk5f3cRsURhe1lJmzLWXvfx97Hp5i6sDFqfn7N0i
         71wBsbZOtCYI2ZnLEmHgT4b18aGXkMdqV9A5tEQzWRv99HBN1hwf5Hc8Cu79Twk7nJEd
         Lidw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410018; x=1797014818;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tB3VN5a+JuxumH9tXLszLXaNmUvB9KN3pEt7iUvvrfY=;
        b=lz6eXCV2/0VjyIRjx0hYQOSwIWgrqs3M/xXsyA5x+DdMvkKFcnB0brXlw/a9zrkGsI
         Ed/ModICI3UtD6969V6IuEhDNOlAoh5U8EwpKsuOQl7fJ2XbB2y1XXBXjtg1sjqYpPic
         c/CfqwQLl6xYDWqPmhy38RpMkskNzGvCERNhPB/N50nwSpuuzNhitbXbtda+3s4L+gze
         YWiX5E23Ygkayfp293NUxKtnAfOjrw8oEfwUXDKsuCi09evRYsg6Vyx+e7jeWCRtI3Li
         OSD5dItSxZv5tP1Oj2/lJwJKzm8TNBwkjwbApCcqtaq6OVPXerD9hekw2+PQ1r9qMaOX
         I4kg==
X-Forwarded-Encrypted: i=1; AL+hErFyBE/PLVbLVc+hRLqD6b/1mSzMvbct+1XjSFL7x4Fz1I9w2l9a3d6RlHKs0fC0PG0RlKbP4eSwGN0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8B3t3bFz9rYxEq+X5lhZmG/wCBj1TAiypvEk528ik17Jhnm+nt
	ekcwoDcgc1Ocsl9QzGkNQQvoHqwSnEbyrugevOaZcSySMjuZqt++SmhrGArZuWbxxx58qLlxJai
	nqtx1ytn0GV6Nrp1mur/1y0AEMck02gM=
X-Gm-Gg: AZFdTZdjhjR6jDgRd2m0XUvZPPEAE5y+VX/9XNdSF1JRf3fBOtgjq6VYTV0srnr6aet
	/FNjJc5ivPSfhAC+y3akJlptNWPoOnnaIiWHk39ssmSIxdz8qr7a3mxijX+o1Anw7pI77Cc1KpI
	9fSe8wxYM8txhL4SygcWTkr7I8b4BIfNtZVsSgt2s/3dllMBDLvV5GmSkLx3XPfX3TtgxIKjo43
	PTujHhFdR8lRF6hHVpba2vZSZbguk9SM+MgtKXARdsLzUJm2o/2jhTywoB7fiIQt6Q7Oy6V0NSd
	Jng+R2zEgxYCf9QLxUK39bfuxxYoPIr0Ufdj+S2Lub3z1rC+SoXWynrchmQYqiVzGpPifHEh3S0
	RZ89nLBOrQoEMAgGtt+i531Q9cx9/F+OkLS0/XZM=
X-Received: by 2002:a05:6512:2310:b0:5c1:4bcd:c31b with SMTP id
 2adb3069b0e04-5c386165ac2mr728679e87.23.1796410017801; Fri, 04 Dec 2026
 10:46:57 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-u-serial-console-dequeue-v3-0-b47f6e401dc1@gmail.com>
 <20261125-u-serial-console-dequeue-v3-2-b47f6e401dc1@gmail.com> <2026120341-trifle-eardrum-2a1e@gregkh>
In-Reply-To: <2026120341-trifle-eardrum-2a1e@gregkh>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Fri, 4 Dec 2026 15:46:20 -0300
X-Gm-Features: Aa3M54oHRUNAmjT4aedhRLtHe4HKS79iejQb--6YgnU9l1auq3FrigtmlVQU794
Message-ID: <CANxzQdHfL_8N43-zsoRuWe5Qzgyx1S7k7VZefmZDHbMMxJgUWg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] usb: gadget: u_serial: Free the console request
 only once it is back
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>, Krystian Kaniewski <krystianmkaniewski@gmail.com>, 
	Brian Ellis <brianellis@gotenna.com>, Ai Chao <aichao@kylinos.cn>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	Prashanth K <prashanth.k@oss.qualcomm.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 03, 2026 at 07:36:34PM +0100, Greg Kroah-Hartman wrote:
> > +   /*
> > +    * Held across usb_ep_queue(), so that gs_console_disconnect() can wait
[...]
> What is held?  This lock?  Please use normal kernel doc formatting to be
> explicit.

Yes, tx_lock. I will say so in v4 and use kernel-doc.

> > +   bool                    busy;
>
> Why place a bool here in the middle of these?  You now have a hole in
> this structure, right?

Right, this creates a 7-byte hole. I will move it to the end in v4.

> And you have a lock, a state, and a kref.  Are you sure you need them
> all?  Why can't the reference count work on its own?

I could not drop any of them:

- The kref only keeps the console allocated. A request still queued at
  a disconnect is freed by its completion, which takes cons->lock and
  can run after gs_console_exit().
- busy is not new state: it is what req->length != 0 said before, moved
  out of the request, which may not be examined while it is queued.
  The count is not that, for example a disconnect in progress holds a
  reference too.
- tx_lock makes a disconnect wait for a usb_ep_queue() in progress.
  cons->lock cannot be held there, since the controller may print from
  inside usb_ep_queue(), and a reference does not keep the work from
  queueing a request the disconnect has given up.

> guard() please.  Everywhere.  llms don't know about them, but you do :)

I will use guard() in v4 for every lock the console code takes.

The problem is that llms and myself can take the patterns already in
the file as the safe thing to follow when we don't know better, so these
were mostly keeping to the file's style.

Thanks,
Fabricio
