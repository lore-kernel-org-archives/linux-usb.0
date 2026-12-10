Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890260;
	b=vkrZgj+4osdE9kw3dr3KYd3rIs+pTuWI0gJAyU3srvsmLdj4FcfpD1XfjjtxuaVqakCI
	 BE48QOpIhKFVBpxyZPVfMBV/KMQI+xmpmcDg5D5pxeiCnxXlmB73NVAbRZChyfbs5dsip
	 PkWqa9n4clzJwhEf/9a6uGW+JeKgT0S94YDSIni652PdFYyFplN8f+VTgXQGMipRuwHa1
	 CxhtLri5qVt3jTTMp4vte/on7MWJEXB5PzkZ2rYt6vcenFYH2jq1Q1j9XARnCWVqMM1Kb
	 duC7dSveznuVdTBCNlQkPIPMV9bbpUGE6HxVp1gYpQADwlUKmHE9RBV4PibZ3gh/CPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c8UKIi+QrBxifrgIbWd0z8ax33TW3vQGN67mKH2BIuY=;
	b=P+bMgqaXfGNW5kbPldtm+9NUQ1hYPu4TpgOYole1fJsaX/7adwGePGLc8KGYaULTKz2L
	 Xyun09emweRFmOsDBsQ/HPeEi6U6yo7NqdgDIQ/jaZTnolWeYe0hanNO08WnQZoHFAD1c
	 xTNrHeWnNJ0KqWkiVhME0bF4UqYcNi8KenIOMQOpAOkPkK9SBYXYo/9fiTAazQSJVUPrj
	 iBV/7wQLjeT0o3W646GX11mSV9zboIUkYO5ZIrR87dvAT0597jlQdmZu82+d4mAGKOBC9
	 PR6PZznXZ1oqvXF7D2dJ9/OTMk/fKo3/MNuukYwcf2Z4Lz5dZG+VvrnIesvvQnjEB4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ih9Ji/3D";
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D790F606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D790F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ih9Ji/3D
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921d2f3d65dso3953996d6.2
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 00:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890259; x=1797495059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c8UKIi+QrBxifrgIbWd0z8ax33TW3vQGN67mKH2BIuY=;
        b=Ih9Ji/3DVwxQrxmtSiMbupzdPnttDcM9JPeeXATeeeb/g5XFGBkePKmn4nFMec1cjp
         8NON2/sHSJ1B8cNEu/Gh1vaByqI9jJ8at13B2EA1Lv80y8mwWlBjrCEoKPsHjKe9cx11
         U/Sz+JQY74/E3fXDofagFeCsJ3eYl5pEj+AK4QrQ5WsxXapW3VxZZXvW2tl1iB5gH24f
         TbrmksHuFHI4Ua2Yd9iq0W1dwPDiqRcirTA5KCbiHz+ES6oYcIYVBPNE+TKR8YITp5Px
         8RR17zjJydoT2ERbSfoLLekFPqyBLItO6Zyz7fqLPzW/PaS2rSDsfEpvPwE8/cOyjmVV
         6H7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890259; x=1797495059;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c8UKIi+QrBxifrgIbWd0z8ax33TW3vQGN67mKH2BIuY=;
        b=b3uVEbaifN5miQwesanZhRiXlEmlT+L98UfHt4q1oZ1gBgSOKcCJatbEthIz1O9heI
         JzxCRC1y17d5yiF3tqCCGj5nsQUStcr2R2QdtnZcPs+EnhrKW4Zx5hg/F0L+RJyjqEg2
         TjgXE/4wd9MB71IyULoLS4MZY4N2Hc981XdsCCcFbXZ4zBLGrSbVB6Th0okl58eapbbC
         /V9k4iTQC0WFGbXA5J/go3DQCBK4ucX0U7pS+jB6KXof47r4V/acZ9GFDpBcoXtS194t
         1p6z7mOcaMUg4xtZc//zmjX494rS2aQF8Q/VmH/SpnHy3JYKullsAkv60qpMFN8IP+Q5
         s98A==
X-Forwarded-Encrypted: i=1; AL+hErFC/3JxMT+8IWQwCyU1NgkqlX3azRX4+6jQoCXM0Oin8+ZGRhtsVN8blg0etgkuXGxqMQuMtuGn5iY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvVicULVmKw2wSm84NtRXLAmFUvAtLS6kD3WZtD40f8cqfVDn7
	AOjU/t1gFpLnaqMEUXm2nb1ASkGubHGGcDQbMyBCu+P+A5ZIFJIlKuaq
X-Gm-Gg: AZFdTZdc4Z9WNCi85k6XZ+IoUiiBjb++Abxt8eGBFVrMaaUo3XHkY+KU5DWOx2rsxaZ
	7M1pDzV7Al/tD3JdiiVg00ngP5N/ROW1YVQqpveLo/Sjave3TCw5bj3+9ANf4ixzgkj0B6k8a3f
	UVCqfCDPsKcgVTFMH8EMYi5wPSPf7ES1LnHOyEJ5Szmhpgatc63iljbt2BpksYtXsaPCyGEfuuo
	DodXs2SbUjYNqhxRzKTd6Iw/EnDzOdgSQaWKgm1uitkaCmImOomWTN6qQ4igNZyyPUARTg0lsfz
	LyFRIqrANeqryVJNrydoihj9P738plELuaKxOPu6k636jT2n/wQvaqZyOMI7FypgEYdAM1iuNhu
	OXjSyNil1hKSYUh6px82OlS0J3ucJ0y3X94XvB4YJyaTe9sSNKaxnVjqm33VICYh6BdKC+TBQ9T
	icyUy0YhJDdEgsUpfgeZv1B6d0X7kJMlpBYTVgz9AiVhVhZz5vm6C33P8Uur7JAelfoLusGEUkI
	a0hNgyHf/ThjqfySkuP40GcHf+qzgdUToXGR+ZyZCFlaVjEEhHs2vtuYI9arn3UCwvDUEDZ5633
	uj2v2aTN79ycufSBxgKZ/TOr5kLdCbDOaLG/2BKVvwQdreV2M6oXEMzc0Gyw1nCfX5I=
X-Received: by 2002:ad4:5ccd:0:b0:91e:9b17:2be9 with SMTP id 6a1803df08f44-923c3701ec1mr77460106d6.36.1796890258869;
        Thu, 10 Dec 2026 00:10:58 -0800 (PST)
Received: from mango-teamkim.. ([129.170.41.116])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c316d26bsm37211136d6.29.2026.12.10.00.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:10:58 -0800 (PST)
From: pip-izony <eeodqql09@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Jameson Thies <jthies@google.com>,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	Johan Hovold <johan@kernel.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Prashant Malani <pmalani@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Kyungtae Kim <Kyungtae.Kim@dartmouth.edu>,
	Seungjin Bae <eeodqql09@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: Use the Swap to DFP/UFP bits for the data role capability
Date: Thu, 10 Dec 2026 03:07:23 -0500
Message-ID: <20261210080721.219855-3-eeodqql09@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Seungjin Bae <eeodqql09@gmail.com>

ucsi_register_port() derives the data role capability of a connector only
from the Operation Mode field of GET_CONNECTOR_CAPABILITY. It reports
TYPEC_PORT_DRD only when the DRP bit is set, and reports TYPEC_PORT_DFP or
TYPEC_PORT_UFP for an Rp only or Rd only connector.

However, the data role swap capability does not depend on the DRP mode.
UCSI 3.2 Table 6-17 says the Swap to DFP and Swap to UFP bits are "valid
only when the operation mode is DRP or Rp only or Rd only", while the Swap
to SRC and Swap to SNK bits are "valid only when the operation mode is
DRP". USB PD 3.1 Version 1.7 Section 6.3.9 also says that "DFPs and UFPs
May have the capability to perform a Data Role Swap", and that the Rp/Rd
resistors do not change during the swap.

As a result, an Rp only connector that reports Swap to UFP, or an Rd only
connector that reports Swap to DFP, is registered with a fixed data role.
data_role_store() in the typec class then returns -EOPNOTSUPP before
calling ucsi_dr_swap(), because cap->data is not TYPEC_PORT_DRD.

Report TYPEC_PORT_DRD for an Rp only connector that reports Swap to UFP,
and for an Rd only connector that reports Swap to DFP. The power role
capability is not changed.

Fixes: 335e3eff220b ("usb: typec: ucsi: Update connector cap and status")
Assisted-by: LLM
Signed-off-by: Seungjin Bae <eeodqql09@gmail.com>
---
 I found this by static analysis and have not observed it on hardware.
 Section 6.5.9 of UCSI 3.2 says "If the operation mode is DRP, bit 2 will
 denote whether connector will accept any data role swaps that may be
 initiated by the port partner", which conflicts with Table 6-17. I have
 reported this to the USB-IF.

 drivers/usb/typec/ucsi/ucsi.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9e453d216c16..2464709654cb 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1864,9 +1864,11 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 	if (UCSI_CONCAP(con, OPMODE_DRP))
 		cap->data = TYPEC_PORT_DRD;
 	else if (UCSI_CONCAP(con, OPMODE_DFP))
-		cap->data = TYPEC_PORT_DFP;
+		cap->data = UCSI_CONCAP(con, SWAP_TO_UFP) ?
+			    TYPEC_PORT_DRD : TYPEC_PORT_DFP;
 	else if (UCSI_CONCAP(con, OPMODE_UFP))
-		cap->data = TYPEC_PORT_UFP;
+		cap->data = UCSI_CONCAP(con, SWAP_TO_DFP) ?
+			    TYPEC_PORT_DRD : TYPEC_PORT_UFP;
 
 	if (UCSI_CONCAP(con, PROVIDER) && UCSI_CONCAP(con, CONSUMER))
 		cap->type = TYPEC_PORT_DRP;
-- 
2.43.0

