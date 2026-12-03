Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269194;
	b=xNLbvDMVgmuFeoJx1bDUumuAa/cnw32axVWIxJSoXIwDQvmS67lPpVzJqyJrEixYw2tf
	 cLBnV7PoS1CqPVabmYVinAzrt7eCku1VwM9KKbyNsYqdkvlltMS0LpWQrWx84Kk/pF686
	 qn7sd9k0mG81LqXhgrpp4To1Ygkuc4TmVC8Mkuq8mpeb392piCQQ9ZH0KHhnCFI0e2IZP
	 BGUJVrqMBJ9wuANbk/oIUGPj4O6YW+hx34nOFQIJgELY0WK6hWbqu/guswqm1n4fKc/of
	 gw0Egynm07liP76+xz6V16Nlfg3/PcNk7XQR/8/QMGEF4U51ikFy4CRe+6fgcVhC+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269194;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=hhgOv+kJclkRhowTzLUExwMUQ3O7i3pOLwZhGqfRXUU=;
	b=3eIHkfHm0yrl3qRrGRUHKhq1E/fBfCkkEN4lbDK88CmcrYrMq6WLOnctb/8mnkMZmIth
	 OO/GgFrHSdQSwVIPnr8Fd20+/UUeyXOjQugW3GUjJSUYLp0jKPKwT+eGQfTDnyCdBaZce
	 Is7cvnuFU90gGFlvZNMVqVdnInhd8WvXWUyI4rNB7ePjDazf2CpALN8Tmcvqzp4J/Yw5F
	 JRiNk7ldE8CdatLlFThvHSqua/YIqWeFMeXswjCURHXCu5JPFTIG62cIL47FueQb/ei/K
	 RzxtFbRSJzsbj4TztWHYdcA5nKUWfHKxezQmKI4RKdzHQJq66Cnqw/0dSZEDVYrOyaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AE0606A32D;
	Thu,  3 Dec 2026 03:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7AE0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADn9peG5BBrDahFAg--.15087S2;
	Thu, 03 Dec 2026 11:39:50 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: appledisplay: validate interrupt report length
Date: Thu,  3 Dec 2026 11:39:48 +0800
Message-ID: <20261203033948.60708-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowADn9peG5BBrDahFAg--.15087S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Wry7Cr43Kw1rXFyDJrWfGrg_yoW8JF4kpr
	WY9a1UGr15XFs2g3y3JF13uayfWa98tryUCFyIkws5Zr47ZF4xC3Z0ga4FqF48trs3t34S
	vFs3tr4fZrWvy37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUyC14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxAIw28IcxkI7VAK
	I48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7
	xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xII
	jxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw2
	0EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x02
	67AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUa9akUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

A successful interrupt completion does not guarantee that both bytes of
the report were transferred. Resubmit a short URB without interpreting
the buffer as a button event.

Fixes: 069e8a65cd79 ("[PATCH] Driver for Apple Cinema Display")
Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
---
Changes since v1:
Check the actual length before the success comment, as Greg suggested.
Previous version: https://lore.kernel.org/r/20260830142410.37791-1-pengpeng@iscas.ac.cn

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/usb/misc/appledisplay.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/misc/appledisplay.c b/drivers/usb/misc/appledisplay.c
index 16883592f7fc698ae1ca127bfd52204100e7ed97..ed7148d9a22dd9927d72aee12b3e293373e66a93 100644
--- a/drivers/usb/misc/appledisplay.c
+++ b/drivers/usb/misc/appledisplay.c
@@ -81,6 +81,8 @@ static void appledisplay_complete(struct urb *urb)
 
 	switch (status) {
 	case 0:
+		if (urb->actual_length < ACD_URB_BUFFER_LEN)
+			goto exit;
 		/* success */
 		break;
 	case -EOVERFLOW:

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

