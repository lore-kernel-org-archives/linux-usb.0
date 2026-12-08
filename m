Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736146;
	b=P1+eH9nyhRfZJbs8lznpA9PDlFs4vPLReMSjAA5dTarwUMuu8AZVbKdoUc0BvsWS/uwd
	 Y0cmf8VZvx9yujx2k1XsxNO2dovcDs7WPdTpNvgHvAOY+t1YZ9Yr27DSGLyza1Q+f4CDg
	 NOpf/zKFcpaeKYz6/BPSKBZU/Wh/pNGoPL7+qhY/4mLnqBvOvB1nlc7hw6IW6dGkzQkiQ
	 jbaG1lVBYXMoO5YcJfv/566T73DOJEuYx7BmIg7uC2wzGmBHf6BKVgqURPOoAQ3NmrC4w
	 ZjowxxXUly74bcn7z3q0G+b4mnes7kJZGOhJmhA90wOaoXraoDHNz4UlLCZ87QCXeSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NylVbw21xptfHlkNkIvwh4SBllOVgnlJSYPTsBFK0Wo=;
	b=3CvKfysxzRTlwVreHSHmQL6Caifsp/cdVC/TOr5eyDk7ew531BZE7d2YLJOVaYlXYquu
	 tVW6W7ogtkU4SSpi3y/jQRjTO/QN1iqTnM+Zxanm/wvhH48uDUkQNUtitIy4/MwDl/FRp
	 UFGcjbc43iFEYombEFANEEDNYKDQ0jUah9/r5jTGIRSgMeHgXaOJISnTrjE0fcXoyTmcC
	 Lpun7QMVwNRhIWpk3iP2ro5NWOMR8HAGue2gVYH6nJoB2GBcw0QXoVUALew4ZnIaal7CQ
	 uYgk/tCq9xlPWjLzZl+7tRqbhZnITjWNdrQMdAUTjPFZaQ8CJ6XFvG9slYp9CpJV6cA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pi5RwHUH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077AC606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 13:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 077AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pi5RwHUH
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491846221ffso4011093f8f.3
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 05:22:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736144; cv=none;
        d=google.com; s=arc-20260327;
        b=qbzzfdaQ+ZP8jqQq8tY8F6pXGV93p/DhahwqyUb71Up6fZ0vMfwFUMUaueeTSovwA5
         YOXP8A1B5KP6hrd+/rzKxnN8OnWxONyJlpA91p0CHPj9vsvYPz9LyK66kq3T/O5tWQ6o
         ysjIWBcOEyJLxZcO8X9g+sTaaZqnS2ENKqUWg7xYsAebtpafcYGxlOrppqTK4g27aHlH
         mbP0Mf63sh6KpliyL72ga4ACGnFY8EfVIf1L831U3GgJx4yWad7/BoUsRpYwg026HcGe
         gA6UyIB2PWLHS6o4HLjOa1OfYM0nx7qWmek72Uz5/FzlhuAMOyEtcYQ8U7sJdd5WAFLX
         hlRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NylVbw21xptfHlkNkIvwh4SBllOVgnlJSYPTsBFK0Wo=;
        fh=pCzwVPomkcMg6xSZLZLWwyItbXtT1G3T/iYwRZluEEc=;
        b=XU/hU6U/nWqY7tfpWcsZDGU4Gbop5c0lb4LhceiehXLbhDpvfi6CeZ5qymlj7wUBGC
         WqkWMMurRPLTjKP7PQCduNV+WgYuFnj9AcapoGQKwPPfcMZ9Pdrx4SXVDMPy47zHyNjm
         SUM8oD+VcJ2fBQ5xw/LjMQ+EGbFJinAT4HWm7U5xzcamFcP0+5m3ilA2vMEXzHklrFT0
         4P8w/nbwhLG7tbBW8Bn4Z8r9Pe+3lpcO87jOkimj+I8+DIx7oTZsh0gW5xIh99xjYg2W
         aUAhFqPF6oNSL+ro0DOwWlUIr9/SD99B7kTJMJQRXLssuXfIvjS2659cWr8+bn6HRhS9
         1nag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736144; x=1797340944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NylVbw21xptfHlkNkIvwh4SBllOVgnlJSYPTsBFK0Wo=;
        b=Pi5RwHUHLnYSd6tlYQ8qD1j5at77M/peryUM1TbMit+m4Pffve3BS77pDB6Q7KZvIe
         tW8znSC4SnAq3oSsqI1gFYjiehi9MwB+bPpVsGtVGY4BOtrNMUDd4TJ/Vl8reMdAS5vV
         oQqPuWZ7RS9eeQRx1VtGW/6J+jzJRhlzPZetbc+w5U85c+bXCanB1KWrlTzYMId5d4/+
         vxPk31Ay8P7VlnYKCaSOLpMiHpPWelprf3YRPOsRkKrFyBksAby5mxEM+gEh7INc0xnU
         HM5/KO9+O5lKxYIk8qzN56OAyY3T0bNT+Qpre/SGVwPC6Scn+By7d8yKBIy81LqAVKM9
         1iRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736144; x=1797340944;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NylVbw21xptfHlkNkIvwh4SBllOVgnlJSYPTsBFK0Wo=;
        b=T/m8Ozd0yStNyqG/lkowkxF+l6yDassZH70NMT7+n6kP1LHvacz4Vscic96nr48x/g
         m9KD2WG65pGo+hjCJssZ/MNmrlPiSuzWTkm/gA8j+nY9jODo6Bt1vUNieqS+usdb5h/F
         UpgxL4VyECPoU16zYFIi+UNmGDVwBkjQ+DBqb5rsIVzGukNoOm3hu1p1dauzAmtsBSrp
         rxjt9Yv3VFmbFfzzv3zgiWgPBuOVNRlNs2dq2k+HfqZn6y8r21r2YWxL77cekoLtR70r
         oMvbux7fg1bkqi7gtG4HXZPDKS0SFtEdUpLHvn4gCB4ndl2XxpU0VemScZSoxpWo0B+I
         G51g==
X-Gm-Message-State: AB4q+uF63lP3iXAMoA4z4J981z7X50UqLb5JBDTDDyOew5iKkkr2B3B0
	CF5HRcqS31H2vvEsY0AXuHeDhYBfN4rQlHPKRCRR0S2w8jVU0O4D61jr7dczc4JjJWnvLWHBpI8
	jl65w2oV9KZzLok9FQsc8t/GVL+RefnRjk/Mh
X-Gm-Gg: AZFdTZftKe8D/EqIq3A6RUOrKDa/Me3xM1TuM71jsp2vmhJ0BbRGpA4A2aXJiVfZR8x
	uzC1wZiQzroictLAFeRzogkh892ZRXXmWEVEwVoLw4AuFI+ZxP38zDRfDS5228yF9RPD9C6S9G0
	d6N/grcuxNbixB8Im0VsQq0vAPaff2dt1AZz56YenprpoipLWpXfPTfIqFI47xf3SNh+DqJsbcw
	LFXBFma/d/cvJZ/y/OxOWCtGma3B6BC8urqfbDRcVT/EyA7fPuW0HvyNeQqT4CC/ve0+frg9S+b
	t8C3QG9czYf4/0xpy33VrAeIZ+5YfxileTzir3fnse4VlIN6W8gskLN38iZU4KydRmmAETMRV9U
	HKEgHt7pBDjb9FcQwnkyvaIqjgWn71Eag4Y+qxFw5jPnwNpJe5GzGzEZobl0=
X-Received: by 2002:a5d:5e89:0:b0:4a7:b8ab:df75 with SMTP id
 ffacd0b85a97d-4d1ebca08f3mr26499228f8f.44.1796736144085; Tue, 08 Dec 2026
 05:22:24 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260910105359.12915-1-syedtayyabfarooq08@gmail.com>
 <CAKD4hN7z8Mf-EXJ9DUhDuxzbbEWShGM1aSQ2=5SQ=8F1wfVprw@mail.gmail.com>
 <2026112020-reviving-pretense-0353@gregkh> <CAKD4hN7AhdD9qC9-7_w-0Xqv84kR33dtPF8yq+8NocjwNVyNjw@mail.gmail.com>
In-Reply-To: <CAKD4hN7AhdD9qC9-7_w-0Xqv84kR33dtPF8yq+8NocjwNVyNjw@mail.gmail.com>
From: Syed Tayyab Farooq <syedtayyabfarooq08@gmail.com>
Date: Tue, 8 Dec 2026 18:22:11 +0500
X-Gm-Features: Aa3M54oS9R2EMCJzwDcZQYzkmXppYcXWl8xMGAfAYiGeBJddb4ejmL8QFEr7tMg
Message-ID: <CAKD4hN7fZqB+D+fa7eD76ebMGnT39=CkAy+dyMjrbmvwTDsWsw@mail.gmail.com>
Subject: Re: [PATCH v2] usb: gadget: u_serial: fix use-after-free between tty
 open/close and gserial_free_line
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: "open list:USB SUBSYSTEM" <linux-usb@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>, 
	syzbot+fe63e4d633540f230624@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Ping on this=E2=80=94did you get a chance to look over my comments on the
sashiko.dev reviews?

Thanks,
Tayyab

On Mon, Nov 23, 2026 at 5:53=E2=80=AFPM Syed Tayyab Farooq
<syedtayyabfarooq08@gmail.com> wrote:
>
> Hi,
>
> I have gone through the concerns. Both points look valid, but I believe b=
oth are
> pre-existing and independent of the lifetime bug this patch fixes, so I
> would prefer to handle them in follow-ups to keep this fix minimal.
>
> > If a concurrent USB disconnect triggers gserial_disconnect() while the
> > lock is dropped [in gs_open()], it will see port->port.count =3D=3D 0 a=
nd
> > call kfifo_free().
>
> Agreed, this race exists today. gs_open() drops port_lock around
> kfifo_alloc(), and ports[].lock only serializes openers against each
> other, so gserial_disconnect() can free a kfifo that is half-allocated.
> From my reading of __kfifo_alloc()/__kfifo_free() the likely result is a
> NULL data pointer with a non-zero mask (NULL dereference on a later
> write) or a leaked buffer, rather than a write into freed memory, but
> either way it is a real bug. This patch does not touch that code path.
> A possible fix is to free the kfifo from the port destructor instead of
> gserial_disconnect(), or to allocate into a local kfifo and install it
> under port_lock. I can send that separately.
>
> > Could this wait_event() block the caller (configfs rmdir)
> > indefinitely if a userspace process keeps the TTY device open?
>
> Yes, that behaviour is pre-existing. The wait was what kept the port
> from being freed while a tty was open. With the port now refcounted via
> tty_port_get()/tty_port_put(), I agree the wait is likely redundant.
> Removing it changes rmdir semantics (rmdir would succeed while a tty is
> still open), so I would rather do that as a separate patch where that
> change can be reviewed on its own.
>
> Please let me know if you would prefer either of these folded into this
> patch instead.
>
> Best Regards,
> Tayyab
>
> On Fri, Nov 20, 2026 at 6:55=E2=80=AFPM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Tue, Oct 20, 2026 at 05:41:33PM +0500, Syed Tayyab Farooq wrote:
> > > Hi,
> > >
> > > syzbot has tested this against the reported issue, and the test passe=
d
> > > successfully.
> >
> > Yes, but the reviews for it are not ok:
> >         https://sashiko.dev/#/patchset/20260910105359.12915-1-syedtayya=
bfarooq08@gmail.com
> >
