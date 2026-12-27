Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798379364;
	b=EotcnN8m9a5EiFcthHt90z9N4sjku7fAjYT087s0elgwPFPfHz1rqKG3Lczu0YmWMsPL
	 zAcPpEE2NauYwxm3XOIaiIeXSiirWoi6NW5rWgyFTGpH0E1zPEeBB4B2C0rFq/8qsepyu
	 yS4FrW4/VAHlGp1Jb7BVXxFRxpQakz92BmObEyUpayBShnR6c83GPjpjBdqRpkOrP27O9
	 HKsT2p8mcEctcH7At5ofbjKlSHTiyU5NKQe82dagmX/2hBwRMP8p33kYlzNlXhbQHPGnP
	 pHtUuuQkRkrF0g+hGXxGeEFN4dbUtb96kAo4vOmGurq3uFvn9WbDyKo+lD7g9sqZzTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9Li3pe5Jlb2VV6jZzR42zrrfvzaEuDlteRBIkVHeu+M=;
	b=iwWuIsezHYXonkk9bqOHYf6p5H2u+Uy5gh6ikeAfQkgLifeZ6hitK6AEsGgluoR88CHr
	 77TkYZ5/VdRK0WX15G1WbOXlUsinYH3RlVhAbxDz3B95SBYdd9+p9wd+WdzIm50x7QNjL
	 wWG3XfXGlYoaOzHXXVBWhbVxVgltKFhhZuO6zqt4AT1aZvqnO9IAzAQcxunWkoRrRwepk
	 3P40bSXR/DGInAe9E4z6z3v3G4UyXGOwjUBl9Ibng8ibv8p4P/4GtIOD+yxGvJdEgw73K
	 99UF/Pck8sr36rz0EijETrKDZiaQp/ou7149jfpnT0KqJGmGahy3cNWMXe7+B76E9UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzDhcOMI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AADA606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 13:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AADA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzDhcOMI
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b9149a795dso38207627b3.0
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 05:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798379363; cv=none;
        d=google.com; s=arc-20260327;
        b=Z9pycBChdrxbVdwZu9D3ksKS9GT5TjnNmUI83jtYEhYtdUX3gDkODWr2fhBcd8xelG
         X25fjI6PON9L2IAzYWhu+LwIM/tDj6yF+txl48J1++3k+OiujSsrdDJ2Un8/NxyqMcWr
         6ULamcB95jzGtoJ/NdHPJR+0qzDE2f47fzV9GoVQU4OFJI6OVpiXIaxBbSGu/Xl9Q4LL
         17iBnal9mUiQl99T7m3YDXqWuygBWhdL/K9MDyiKZSXTRQm+KMtpTXKWsCpHul8vd0Ea
         scsoscB3c0sB41GqCu2/wYx61VD0uKn6bIw4w4XPCHlpR/Q44LvwH5WlXMhH1y+8YX0t
         hmiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Li3pe5Jlb2VV6jZzR42zrrfvzaEuDlteRBIkVHeu+M=;
        fh=ynC2lWomFd2VOXshzsXyYnG48hKcj3hEIvH0SmZIy+8=;
        b=RLK5avUmuJgahqjPItaW94+6BCHjWYttdIO8ubMaH6x1qsvwUpPpCn8xg/UQ3Ot8Jt
         rEjVnJu3dglfwchgzAur/7X3Dn0DW6ucUJvSR+QBYNsqyhdUTYvBhPW6gs7I5JnnSA3h
         p4fHXjvDTi9LHjvPVBBokg2tYi3we+QZzTF6I8xB1Dg28KnA5q4K0rnk0hr7Cjxpddbl
         5tlGsZLoeAkaRBMqH2/OtLP111f5tyP+pbPLYVgAlR4+g3lq39BsRjlIKuHoMd6niT4a
         4KdcVMAWXbmMZuE07B8Ge+xxsHGcEAuQE4JcSklp+QRWg5cS1GQa9ZchQfjqBMYHd7CK
         EH5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379363; x=1798984163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Li3pe5Jlb2VV6jZzR42zrrfvzaEuDlteRBIkVHeu+M=;
        b=uzDhcOMIcyxXew8ZcgtDdg5qbQwTHVS5g6G3tzQKeZ0Ph5RVmAP90z/SXcVx4sZOKf
         lnLyFEJNWYCt4oUAV0uFg4tNR/5JMfN5SF+kp8QBzOcPTW59PW2UqCKPf7J0OqXw6+71
         bhTEQJYt1kmS/enyUcRlNPsNrufNJzRHJPL4WlTtDN/yvJvgMPuzr9uZinj683/UBbxC
         hYBa1B167/6joxhVby0Hlh06dBQZ9jlz8Z1S3RD6uhYQQdGN3fAzrJoHjEj4NUnzMKIc
         TkSjH7dhVd9GKUPn8mz55VunTQlVXX894wHkTRs6tUZwL/NzBeKEBQwlGt5sXMi22Mir
         WrTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379363; x=1798984163;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Li3pe5Jlb2VV6jZzR42zrrfvzaEuDlteRBIkVHeu+M=;
        b=wyOv4PZWgNpIaD1r2VDMTAuoEIGeO62AohQYhN6uSrnZGPCN9BjK5gML8kHd8WtQLK
         85CwjPYXEcN9dFib9Bf0MofYIx32T2jIL+KuGBPtE9UA3lkONu2YbriXHVhTrI1fIyPq
         adfv3dYPZdzlQNtWzBgmUXlhicrgGJWgX+CpQlkjwrVOlsjJMTj3QRbBegdeDkhoRORj
         x66FSJ8zcJd4fvZDDz7keF/8JNwelovM5riqwx+pRMhgmwtqdKPUEx/uhKln4/xxbx+b
         DN7sbfd1T94n/kkB6HZ2AqgLaTUQ611l5YsuY+bOGfUVo+HLnAVyBn53u13rWYkfwepU
         3SmA==
X-Forwarded-Encrypted: i=1; AL+hErGe/52YpST2hfiZtLFdHjR+XkDsizsvFcakb698/c3Pe7O+UugIOu9rfK068dWvecN520ToqmpiPwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMzzsmXPwyomwPKnUWYoyX+Cg6Yww9TZaPQjgmDdGS61tCo1I9
	XCWgkUyPIZDUiDsI5oiH46/7J3Ve8OPguZBFokmWO9E8i+2XKZzWV9CWMuZD5S9kv9ui6/vtUVX
	ySHqaxxcZH0zfJx+hCo9LRGz/av9yUJI=
X-Gm-Gg: AZFdTZclSZED1QZFWxa86tZAd5jPaxjmzw2AgkA7vP2kxmh6n+zcgHeLtjMvC/Gsxpk
	Z9XlJZ2FcN5p20sFBAK4Xj1Pt/xmXDlrDKaKEYoAIbGHBLL6vl2bakKpB8w0dlH1AsxBpHYTy9B
	E9lUnVXs9CmFydew7pyYTb1shSQiK4T4u88XstXTo9ikzqw72cq0w0DIQy0hPf+Spw1B/r3erig
	5nDvNZTRdZwqbYaHdxSSzL1ujVg6ySUEpCfmRWDIN0N/I619Dbk435z+iQc2zujiRt6MnvjYoqa
	1AM/1iJbdiDOjJbyVfiNsWmJoqjsTq6atSkm+QJwTwJEvUKsUt0JTUHYhbwxp8obkMKe0897KvW
	vpAOKagpjLk8+AZFtPBIwW8Ab0dMLuGzMvyaPW+PZk6ZRAO2SQpagu17dHoDc
X-Received: by 2002:a05:690c:c4e8:b0:8b9:45d8:e0c5 with SMTP id
 00721157ae682-8b945d8eaedmr22170397b3.30.1798379363076; Sun, 27 Dec 2026
 05:49:23 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179837705111.4844.8443341294002002759@gmail.com> <2026122749-girdle-recolor-6560@gregkh>
In-Reply-To: <2026122749-girdle-recolor-6560@gregkh>
From: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Date: Sun, 27 Dec 2026 21:49:09 +0800
X-Gm-Features: Aa3M54pml38wgCBdO25M3whqySiKyLEblH-GVDDEAuyk4e6XoNhIp5gj3qqCE_o
Message-ID: <CAOhL8paZpTX62Tjrio0yE2PXkfkSsXK8x9V=Z0izGa-_Zb7SKA@mail.gmail.com>
Subject: Re: [PATCH v2] USB: serial: kobil_sct: serialize interrupt OUT writes asynchronously
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Johan Hovold <johan@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Understood, apologies for the noise and for rushing v2. I'll drop this
patch since I don't have real KOBIL hardware to test on, and I'll slow
down and respect the 1 patch/week limit going forward.

Thanks,
Taiqi

On Sun, Dec 27, 2026 at 9:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Sun, Dec 27, 2026 at 09:10:51PM +0800, Taiqi Ding wrote:
> > kobil_write() submits port->interrupt_out_urb in a loop separated only
> > by msleep(24) and returns immediately after submitting the final chunk,
> > while kobil_write_int_callback() is an empty stub. In addition,
> > priv->buf, priv->filled, priv->cur_pos, and port->interrupt_out_urb are
> > not serialized across concurrent writers.
> >
> > If the previous interrupt OUT URB is still active (for example, on a
> > slow or NAKing device, when bInterval exceeds 24 ms, or across
> > consecutive writes), kobil_write() overwrites the active transfer buffe=
r
> > and resubmits port->interrupt_out_urb, triggering the "URB submitted
> > while active" warning in usb_submit_urb().
> >
> > Convert write handling to a non-sleeping delayed_work state machine
> > protected by port->lock:
> >
> > - kobil_write() only validates state, appends to priv->buf, and
> >   schedules write_work once a complete APDU block is buffered, returnin=
g
> >   0 when a write is already in progress. It never sleeps and keeps debu=
g
> >   logging outside port->lock.
> > - kobil_write_work() runs in process context, stops and later restarts
> >   port->interrupt_in_urb for half-duplex adapters (Adapter B/K), copies
> >   one chunk up to port->interrupt_out_size (skipping invalid <=3D 0 siz=
es),
> >   and submits port->interrupt_out_urb with GFP_NOIO.
> > - kobil_write_int_callback() advances to the next chunk after the
> >   existing 24 ms delay or finishes immediately on completion/error,
> >   aborting remaining chunks and avoiding read URB restarts on teardown
> >   errors (-ENOENT, -ECONNRESET, -ESHUTDOWN, -EPERM, -ENODEV,
> >   -EHOSTUNREACH).
> > - kobil_close() marks the port closed under port->lock, poisons both
> >   interrupt URBs, cancels write_work synchronously, resets write state,
> >   and unpoisons the URBs so late writers or callbacks cannot leave an
> >   active URB on a closed port.
> > - kobil_port_remove() clears driver data and marks the port closed unde=
r
> >   port->lock before cancelling write_work and freeing priv, preventing
> >   use-after-free when concurrent ldisc writers race with disconnect.
> > - kobil_write_room() reports remaining buffer space only while open and
> >   idle.
> >
> > Reported-by: syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
> > Closes: https://lore.kernel.org/all/93f47100-892a-4cc2-ba5f-8c10e26dbf0=
8@mail.kernel.org/T/
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
> > ---
> > Changes in v2:
> > - Replace the per-port mutex and wait_for_completion_timeout() with a
> >   non-sleeping delayed_work state machine protected by port->lock so
> >   kobil_write() never sleeps in atomic or console contexts and does not
> >   stall uninterruptibly per chunk.
> > - Clear port drvdata and priv->open under port->lock before calling
> >   cancel_delayed_work_sync() and kfree(priv) in kobil_port_remove(),
> >   avoiding mutex destruction and use-after-free on disconnect races.
> > - Poison both interrupt URBs and cancel write_work in kobil_close(),
> >   and expand the teardown error filter (-EPERM, -ENODEV, -EHOSTUNREACH)
> >   so late writers or callbacks cannot restart interrupt_in_urb on a
> >   closed port.
> > - Move debug logging outside port->lock and update kobil_write_room()
> >   to reflect buffer availability while idle.
>
> Please slow down and do not send patches so quickly, and again, test
> this on a real device.  Make this 1 patch a week at most.
>
> greg k-h
