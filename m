Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801255;
	b=SS/yJra4VirvgKBnRZRRO9Z5Kn5fUoIZMy7Ld0wY+w1QDLOAoJiXlGoOy5Gluyc1zIDt
	 qPbEZjkyzYhPocv7t2fC4Q6hSyxy3dvL/MdUk42EYYxNZFzZU1PuBlNR40EDFOFAQtXag
	 Fk73p1bJcoPppjHB0DmTQ2bzHbm7LP6hwDpb4ij/KrtLmZKPQ/6/hHjica5ExiK8sLu4d
	 DPZzg8RfRWgvaMbuJVlXXkvdpAao378tq53ZzNrK8ZEe4OY09CTUvgSJ+hvpCuoxJ5ezA
	 fXOMeHPA5yKsqdJOCW77J5RhFT8p1SekAAJqsUJDdlQpT3KX2GTLjOrZXV5NuTN6r+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer;
	bh=vfPYzPc0IHloLDYDIYZXvLzkpnXWEvgDNTW4RUdZWlQ=;
	b=RRwj2ZfGiNYMiH802DWNWGuLLk1djNsmqo6bMz3ITTRWSzj8AmGvgy1oc6gjAUOviel8
	 Gi67XFgX2Fe8jBhRLlzETFZJnciOj2J/WpAHlitVID12vtqyzfxnJCOMDBtKl1hHybt2j
	 7jkqPjxiITR0gNKzOaOdqYRUxaS3C1I1klB6yn32pW7iX++gGqEoRnemUm/o855/byu31
	 c+PKRWlagYp9rUyKzgvRX1SZzh8xy2jL33GSfNJdGkA8sPnHPKoGwV+IJ01sqX5eKB8oA
	 84xdXUsJav1cbZOLFpuqLCqJnkbPVQIdklsx6NFExnnQjzjihOcSjQ1Cf9TbQZv3hag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3UlckWN;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0669606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0669606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3UlckWN
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so1132441c88.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 23:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801254; x=1797406054; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vfPYzPc0IHloLDYDIYZXvLzkpnXWEvgDNTW4RUdZWlQ=;
        b=b3UlckWNMRcms6zQ8kjGGzOnri/9izBQom/XXJEBJZStrV0liFGSV7zUwdx9Pxy66h
         Ejr8WIH+/mLRx2geCUcLm+vujCh0JkhEEqKxpcSgJ3y3gPSYDSoEWg+aXrslMcMVr2S8
         zj6Hi4ZYCNKu9jqz5tIL6GE8160jTufrzslQFEmwyi66zEJaU460I9cKZn7kW883wgSy
         Ycxd9kyM2NJMc+LjjrBYmV5/4w19lYHxWsW/WjFwnPhY0w1GRi9TDApWY9JD1BhPgJq2
         taeC0TB8sdjIivb79/vKekQ1MaGh9yEitR+VqPyWvwthPwHvFYvyxga5aDv15odO7X23
         oXpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801254; x=1797406054;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vfPYzPc0IHloLDYDIYZXvLzkpnXWEvgDNTW4RUdZWlQ=;
        b=YYI302PW0kJkLovQMmrn+SToIcyg11fZaoFQVm0H3rupnO53k3Q2wjJERAL6YSTZLO
         3zUEI30gzHkCvjvB0Ij9/wGRfYp0qKNfRzhHhKIX5EqXEh8onMqfgDTlUT/4mPrPVKeP
         mZqgH2T6QEajSGyrZKrV3CboxUiKvgrvcaikQeohd8oKnllU6ldaW6gh82E/lyosK/tI
         FsGdwVkx+bOmd+Y9hlW652AbMBEx3Vze5PPHkIzxP/2RCv/DQRfUtY1tMCHM5m1Ir44c
         xXSUzYp302BWoYuk3MWRXAaubEOILCov77E5M5V6aZ30SwZP6Z1vwDRGTViyFtiGqAEv
         Cvsw==
X-Forwarded-Encrypted: i=1; AL+hErGhdwE7wVvm4cBMyHhFhR7UyIq9xcb6j7u+yWCo1Gcbr5n3dMu8D5iJv+vbOeJNhX7jjWDwRb1uLGA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+x/v8cLTPLh4b1bKpHKTWlnaKh2XueVeUZEkQWp/NA3CQ1qp2i
	bPiQ8NodsXwYuSHJibqzznB/eT4pL0cJT0Ebwv6pnzBTIuYSy9qPafiF0kejuC8U
X-Gm-Gg: AZFdTZdFM9J1L6XKsJ950osDjV5a3JPCnm2VBQ+rZEiDNRjtZLg2Gj/sBxbctrYc1Uo
	1oH27WK7IB54DPIpx+9xJtJwMSu7TKnX0WUcqWUI3i543yc4cO6eiMbsyBXUkc6StXS6gWzxi/x
	/oabjCVVa9lJTL0tM05KvW0xsa+bTrgtudGvritPWfhJw6EfG46PCb3ERNIHYGUMOyEHD9/IN4v
	XgAnARrVN31+DCd1hHkU8S4aTv8FUEtn7Ofhu3X6z549AdZwThLENP7O/JsB3J6CyxI9G3aeJGl
	6YGEHrcCKNoVq8VpjaRhpxWEk1/zWiNpVKx+WR5XPRkDy7XT9H7tex01jdgQz2U4T6vhV5eIcp8
	rl6Lc4YPF48Amrs9pSizhCkbF4hjs54dD1gM14cMkLOPYt3tVEhFWgGOjGIgx3UCZOujVUm27jH
	6J9xwxF2L3FX68kemm4NFyAa58xzgICM9Fhp/NJpPhoQgAwQkjqr0GhEowHHBNK5fJJ/r5ySi7N
	ceM7UWplhCGXff+bNz29Ug7k7AofbMi/k2AdgdQJFQBc7HEIXF09MSkJLvRifrtmv2BRoDx4GsT
	AzAgDRqK/Um0Xm6Hh9gu1xgCibtFBcehCWlOs0DH+3mVSStgLoUZX0DIszL+TbX2OWPo
X-Received: by 2002:a05:701a:cc90:10b0:196:e254:db24 with SMTP id a92af1059eb24-1b5fe85bdfcmr1470121c88.21.1796801253896;
        Tue, 08 Dec 2026 23:27:33 -0800 (PST)
Received: from [127.0.0.1] (li333-194.members.linode.com. [96.126.100.194])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm5122103c88.6.2026.12.08.23.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:27:33 -0800 (PST)
From: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
Date: Wed, 09 Dec 2026 15:26:59 +0800
Subject: [PATCH] usb: dwc3: gadget: Propagate start errors in soft connect
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-codex-dwc3-soft-connect-v1-1-c939058c4294@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMICGWsC/x3M2wrCMBCE4Vcpe+1CkqqgryJe5DC1C7KRpGqg9
 N1NvfwG5l+poggqXYeVCj5SJWuHPQwUZ68PsKRucsadrTMXjjmhcfrGkWuelm5VxIUDjh7mNMI
 6S/39Kpik/cu3e3fwFRyK1zjvvafou/E+0rb9AAs8+XiGAAAA
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-usb@vger.kernel.org, Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
X-Mailer: b4 0.13.0

Occasionally, EP0 initialization may fail, but the subsequent process does
not check whether the EP0 OUT and EP0 IN endpoints are actually enabled in
the DALEPENA register.  As a result, the DWC3 controller may still enter
the running state even though EP0 is not properly enabled, preventing the
host from completing USB enumeration.  In some cases, retrying the soft
connect can successfully initialize the endpoints.

This change adds an error check to abort the process and return the error
to the upper layer if EP0 initialization fails, allowing the upper layer
to take further recovery measures.

Signed-off-by: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
---
 drivers/usb/dwc3/gadget.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index c7d82a2550f5..1d2df8808c80 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -2843,7 +2843,16 @@ static int dwc3_gadget_soft_connect(struct dwc3 *dwc)
 		return ret;
 
 	dwc3_event_buffers_setup(dwc);
-	__dwc3_gadget_start(dwc);
+
+	/*
+	 * The controller can leave the halted state with EP0 still disabled.
+	 * Propagate the setup error before setting Run/Stop, as the host
+	 * cannot enumerate the device without EP0.
+	 */
+	ret = __dwc3_gadget_start(dwc);
+	if (ret)
+		return ret;
+
 	return dwc3_gadget_run_stop(dwc, true);
 }
 

---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261209-codex-dwc3-soft-connect-be4ae053e121

Best regards,
-- 
Stephen Eta Zhou <stephen.eta.zhou@gmail.com>

