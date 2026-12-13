Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129715;
	b=B1ysXGBFdDXcE8H6Jkf3clW2gX+zisWORfaKnS4oi4l/Dlg+uNHwFJSLHs1w3RuJCJuU
	 a6G7RdJTueVcofKFqKqKpP6xCYvm0mE0JWRg5q2N8E9zuQK5cpChf0OyLrfbkHhuinG09
	 vKms0p8AWTbXEZs39MtkfUsHfzMk/sKo2ZoqCKx4nX9IfIvJY9F4LHPEyHN0zgq27iCp0
	 bZZe8ZAfvcMG+f1BrqB+abor6ji4N2ScX6OouZIB1mTtfo1XGdV7NqFfRckJNDKXUkgS5
	 FYwgJatwH2ADhd0VXaQcEz50rNu6NvLDDZyj1wVS1hnmNGtBvhXIoIvyq5GKgwDoW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=vA3rKJ/XZY3zpUAYLArn5Wzk1EeEfQID7PtvZaSZ2H0=;
	b=CU+gimtCqUqQ/jYKz4wIBp8cJjjRLExBDZ6thnjeDQ5521g/p2IWp69xxHXlZLlojNsO
	 AWQD7WO9eArlsv8qpjqe0PJKpzvkvJ1v8e76Wc/OF95f4eHxHZ/P3HjrWIgo0zsveyjgq
	 Si1OufUh0/Ms2iLog3Cazz6RdYtX5shZbQOHlAVGkwXfY0+ffZ/s8VueAfpApiQPAPpo0
	 KogOzcvbDy0rGwFWy41yF9zx8cy+icSd3A8xdpSOlWSGQtNlZ1y3KFthbwfIinBrsV3lG
	 ejs9a/0feC/Vf5tP96aYZ7dP8j3AWIAtTda729/WIdHxnaymXcBhRWyCobgOJczP5Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="kH04sY/6";
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2E5606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 02:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2E5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kH04sY/6
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so377330985a.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797129713; x=1797734513; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vA3rKJ/XZY3zpUAYLArn5Wzk1EeEfQID7PtvZaSZ2H0=;
        b=kH04sY/6alX35nqyxBXDPsZsdpjybDNyoe9zDunGoLtO6zDnMytasL07XiFDumGGj/
         hwQXSJkjAh1DgB8HrzY0it1aMbskDoOjiU9YiwMcKlgbtaFw427wyvLzlNpAlglD8Jul
         4NBpA/b8GEfuDSRX5kG0C2CE3s5o7vo7JU52CKOJi5D6aPPnylYhuF1RQ7UiI3OO7+XX
         7R8ysCk5JPskI4tlDRj4Fhuib6+hIdbW2id82K4Z9SkJh/mUxiacg9bKOtTkjiHcxrGn
         OFNdTeJHgF8AKaqzvHu9jXo5sn4Rx1ih4zUS21Zi5dMQMEm8e2Uhx2DmXPV9gh4Jjx/L
         hY+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129713; x=1797734513;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vA3rKJ/XZY3zpUAYLArn5Wzk1EeEfQID7PtvZaSZ2H0=;
        b=k7nV0mQXuWweWBTIiq8pLP8yBfFF0M6P63Wa6yitGTtHH96WmBw4fKy+/JAhlUmEvW
         7mEnFkqXdXuwIii1co4XX/kwtqBSzd8ux31Czrb8Pg2Gj96ZStbAblEUdF8USGkG/EQa
         71dOGULQvXeoun/8syRQiWq9mI3jkgu7UOPz3zDdaeJPnovGmbx6XG8DRMg1mSUOMN3Y
         iiMLzCEQ1b1Wms6Tk+zYPCoukU6BIu4WJlLyln7et6GcmnUcwPj2iyS9+l2+RKZFmiOz
         /vjegA5a3h88ju5uhPfmEqVQ2jzMeSbbAHH4E6iojvD/3P7Ta0ZV2LvbwusBJAY9ew/w
         g2fw==
X-Forwarded-Encrypted: i=1; AL+hErGIpJQ9x7Z7wmkPVbWk20tOJeca+N00FGbe+6+JOufuNkFZR5UT1vDnxgjo7lXs4qSLVgZFChYi00w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8G42+ilv99Ialj0BSa8tEixjqSBFQ0yJ60H/YhCyt05lnHUFG
	xc4h/mABmeLbjOJ3qKJXyR6GML0Ifcq1iM0ED0IxSbA9eVIdNQFVuP08oEPnmPJlZnYnheqXwaB
	PBtNmmk8v8w==
X-Received: from qknxy18.prod.google.com ([2002:a05:620a:5dd2:b0:94c:2e51:24cc])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1724:b0:93e:942f:b8b1
 with SMTP id af79cd13be357-94afdf0765cmr587971785a.64.1797129713392; Sat, 12
 Dec 2026 18:41:53 -0800 (PST)
Date: Sat, 12 Dec 2026 21:41:52 -0500
In-Reply-To: <810f5399-0a5b-4a65-99d5-e2ee3c140589@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
 <e1e7601ed2daed9b3bc943b3beba38e3@tipi-net.de> <810f5399-0a5b-4a65-99d5-e2ee3c140589@gmail.com>
Message-ID: <willemb.2b8c28cc3154e@google.com>
Subject: Re: [PATCH net] net: usb: smsc95xx: check for a full RX header in
 each loop iteration
From: Willem de Bruijn <willemb@google.com>
To: Zijie Zhao <zzjas98@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>
Cc: Steve Glendinning <steve.glendinning@shawell.net>, UNGLinuxDriver@microchip.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Zijie Zhao wrote:
> On 12/8/26 5:22 PM, Nicolai Buchwitz wrote:
> 
> > On 7.12.2026 23:12, Zijie Zhao via B4 Relay wrote:
> >> From: Zijie Zhao <zzjas98@gmail.com>
> >>
> >> A short trailing fragment in the URB buffer makes smsc95xx_rx_fixup()
> >> read the next status word past the received data. If the length
> >> decoded from it is zero, no bytes are consumed and the loop spins
> >> forever in usbnet's softirq receive path.
> >>
> >> Check the remaining length before each header read.
> >>
> >> Found by a static analysis tool.
> >>
> >> Fixes: 2f7ca802bdae ("net: Add SMSC LAN9500 USB2.0 10/100 ethernet 
> >> adapter driver")
> >> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> >> ---
> >
> >> [...]
> >
> > Fix looks right. But IMHO real hardware can't produce such a short tail,
> > so this would need a malicious or emulated device?
> 
> Yes. Each frame comes with a 4-byte status header and is padded to a
> 4-byte boundary, so a working LAN95xx should not leave 1-3 bytes after
> the last frame. Hitting this needs a malicious or emulated USB device
> (e.g. raw-gadget). If such a device does it, rx_fixup() can loop forever
> 
> in the usbnet softirq receive path and hang that CPU.

Is this the only way that a malicious or emulated device can trigger
unexpected paths in this driver?

In general, the answer is no: drivers are not coded to be resistent to
misbehaving devices. That is infeasible and adds tons of defensive code.

See also the kernel threat model on this point:
https://docs.kernel.org/process/threat-model.html

> 
> >
> > Makes it probably material for net-next - but that's for the netdev 
> > maintainers to decide.
> 
> Fine with me either way. If the maintainers prefer net-next, I can
> resend it there.
> 
> Thanks for the review!
> 
> >
> > Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
> >
> > Thanks,
> > Nicolai


