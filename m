Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218217;
	b=xpE6D1cLunJ8dbY24V6CgAOwMftnngcF0shj/kAwYLi9A82aZVdtnI5NzNoThhBqNZHN
	 0zUb8sUqYQdGedDnvu+fY2S+SKjgowugs4r7F5tlurpu+YrVOBG6usu3ugSba9ev5oGht
	 x+R7+yTTXuIGtYNilF8L4jNOBYlHJlBxhJwmiWL7ESmToVx2GOsq82G2oVUvudq052asC
	 wUiVQWmggjc9Gp711NzpQz0/wiVaQ+TJ2dEIlrZ31sGoFEETLiml3GZiFzdyZ+JbjDGY9
	 iJDnBnTeMN5YlRYVBPgwa95UIfuBQCJGTLF/8jBWxqYqV9WkiRBbIwBEbFu1EavLgPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=J3Au7W9Rab4F8gdE1OZuidw5VLxonzI1GgpD+FCH1kA=;
	b=UdLbMlv/rsEbor2WUT7e8ZOxfqOsFfdzYYPr4CD8dfsZfcX4jFXFXNf5aVL2bj88Z6ls
	 2WPMMAN8lJ3EUBrQYZv0xtJKrRClYzQb6/Bn1gwygLo223E2Nx+ZIaLrmb85TXLfPQ1Rn
	 wzbmgoc4iE9XyhYuLtKXcw7f4nSg3lxxZNDvYcFZsI9zMKfTVkGWVuQsGUUOHPnFWHpKg
	 JbfIyBk6ibltJJIBChR/4DSrjIFVkkK2d/IRoJlEJurW2QRv9mcG+fhBqcWfmPgmEKcZG
	 NcOo6znFwFQ6+aCyQAJ8jLAaBQm1N4gtOC/1EEdFwsXPFqkGxFx0/G9PWCCHDW0T1qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy8hJ6GJ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C5F606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 17:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy8hJ6GJ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4566298eec.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 09:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218217; x=1798823017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3Au7W9Rab4F8gdE1OZuidw5VLxonzI1GgpD+FCH1kA=;
        b=Oy8hJ6GJEaVrH/83awr7TZqg3iR/ZvgJRlUfBZQX3X3NjszL6loBCVnami7m1mDQsB
         Nw3nmI3eCYzj2kSgeqfJHbwhh+BCcNa3gxHLF12f6sAIe1eclC1kDmwqNI1DIw25XnkL
         8xGhxyxgHg57RL0lZ/YN8kaYjmclJg8Ko4crPhk9XF24RTpb34QLU8s+CS0QmcD0O0EQ
         G/D86FgH2sleydb8WZDlyHCpGs7iAhy2ud9PNnwpNKKWWTtG62nCg68PszvNREOI9eT0
         4gVeX+WcK7dyaFRHAZOaZq2pqmNzXUvWz63yUVUqz7UKl0CZY4Ry+V5QRmU68EPuRV9p
         rItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218217; x=1798823017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3Au7W9Rab4F8gdE1OZuidw5VLxonzI1GgpD+FCH1kA=;
        b=GIplvb6h52cTeoQXCpYgWZL46/EIQHZlJy0bmwrxJWnjHEkjbvlAqG7Dk0xI96Uzzl
         6ZdbsjRbHOJsC/2I/NrtiOnATJLMNDKPewEVUU1lgouxlf3WGEYP5dfWxhKDdbM4Ihrb
         ddHgeGNyE9NLxuvgTR8U1KIptl/mIByMrM6CZ9zgNPf0HA+Z5dsyXAak2g0iBzMYPuYT
         FVWWlfVgUiEKuHbNFqsg0DUnMmzbXunmDwjYDgKUFGgBCAXUAvOdTk9r+OYluVn9eSH4
         ibHXnnQ5ElJKIuG6rkHTfObZuZtoNeIP5kYRF8BGDK3e06WziNXTk1a+K51ewvhgarm3
         CWEA==
X-Gm-Message-State: AB4q+uEmzDGWFyvAjUUm3lE/LQ148+2ktikPH0eHcW9+1AMpWzn0plQt
	jTzLM76IN6Tx71YJg26N7CKpV5K2lbzbQm+yBzFYWPK37ZgBzAgRqWE=
X-Gm-Gg: AZFdTZf4AKg6vFVH9rWNJOdEflKK2/H1/GDRUpWHoyDB8rp8p9inH7ZmKNLxQKNEa97
	wnkhaNwAEVM/mTb5/dBqDQTaiErW/Y2shX806cpVhAr/SN3xV23xz3SbzHxkW78gqSZNT3ZGNe6
	YDOg4xDsnjqlIt/OpS/P3DAcxvw7/gpxOUtnlxcIzGbXeuwxcOX3XV0PvgBVmM4HzFRoRy/V/o4
	2eC53iA55wTfoPeiAT1stc32ftJn38CfMBBU99BtLifrxxW7qxM5VlxIHoZyUnE9/kv0pN6TKDy
	k45+hNIyedbvXrc1WlurpqivQYIzo7RsYxzTSxTYi63QI3gj4TLGxtF5IM1tlJP22HOxVE78ScA
	gWe5Tz10mtl0vZwibTUdpU1SbrvmoRdgjoARPcyoFmpHLll75KcmLc6IFX0G5PraI08uTTMsDe0
	X0pW4uaLPW7rmUD9OMyJhH1dHxpbuqRJOq9L8l0LsbH+l7Vcq8NfkYwOGlzjb/B4PVhb6g6v/gn
	OEj889W9BnPwd5PhjHDc4lldEmJLRaXzXXmDXIB10XJNyo0hojJzAP5ZThIUjzQOCnmfn+Bvimc
	7/f25Oj4ELxqppqySaqwFl2P9BF0AQ6NrY+BH+y1TJx43gkw6ESnhZIjEpI=
X-Received: by 2002:a05:7301:9f04:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38b18344eddmr15637502eec.10.1798218216210;
        Fri, 25 Dec 2026 09:03:36 -0800 (PST)
Received: from localhost.localdomain ([144.90.86.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm31302827eec.16.2026.12.25.09.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:03:35 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] usb: gadget: f_printer: fix the requests lost when the interface goes away
Date: Fri, 25 Dec 2026 19:03:33 +0200
Message-Id: <20261225170335.1019-1-zeroxjacks@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This replaces the single patch I sent yesterday, "usb: gadget: f_printer:
return the request to the free list on disable", which I withdrew after
the review of it.

That patch put the transmit request back on tx_reqs when the writer
found the interface gone.  The review showed that the requeue on its
own is not safe: printer_func_unbind() walks and frees tx_reqs without
taking any lock, so a writer that re-adds its request can write into a
request the drain has already freed, and a requeue that lands after the
drain leaves an entry on the list of a printer_dev that configfs keeps
for the next bind, where it is later handed to another UDC's endpoint.

So this is not an extension of that patch.  The first commit keeps the
requeue and makes unbind hold lock_printer_io for the whole teardown,
which is the mutex printer_write(), printer_read() and printer_poll()
already hold while they use these lists.  Teardown can then wait for a
file operation, so the file operations must not wait for something only
the interface could deliver: both wait_event conditions now test
dev->interface, and printer_reset_interface() wakes both queues.
Without that, a reader blocked on an empty device sleeps through the
disable and holds the mutex that teardown needs.

The second commit fixes a defect of the same shape on the read side,
which I found while doing the first one.  printer_read() holds a
request in a local with dev->lock dropped, and a disable during the
copy loses it the same way.  It is not a regression from the first
commit.

The Sashiko review of the previous version identified the unbind race;
this series addresses it by serialising teardown against file operations
and returning the transmit request to the free list.  Rohith Kollalsi
provided a Tested-by for the previous version after testing it on
usb-next with dummy_hcd, KASAN and DEBUG_LIST; those runs did not cover
this interleaving.

This is against usb-next 190437dbf86e.  It compiles: usb_f_printer.o
builds with -Werror and no warnings.  I have not run it, no runtime
test has been done on this version, and I do not have printer hardware.


Ibrahim Zain (2):
  usb: gadget: f_printer: keep the io requests reachable across disable
  usb: gadget: f_printer: return the read request to the free list on
    disable

 drivers/usb/gadget/function/f_printer.c | 42 ++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 5 deletions(-)

-- 
2.34.1

