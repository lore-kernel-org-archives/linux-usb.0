Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043476;
	b=1NvRDGoh0VKYLnJ0GujN3PVMiBrL2DEx1tCU+AabCxL5tTmlwqp4qPiOvLK7C1x/shxH
	 +MmNH1eOqjboW/Ozv2att6DLPgSNCK4al1Ruxvk6HLqTxyrfHvnJVfFRaaSG+NvduJL4X
	 1wUHM4qfKsle5gUwGIvTxAUgYagtLXQyYD8I38GpWfvw8iI5u5PBi8YzkDzrBsQY3S9we
	 ZZjdWGwYLfEOyA6ZefSN25zBCVSJgvTPaK2TTSIcz8iR1cm/AbLpBbfdMC1EQowdLBCQ4
	 NLTTsmtm1ya8kc2imPZO0MjqpAo6u2RRjR5U+RT747KDzUlla12RDbOMFi+e1CVG9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jtXXluT8szB3YsgjWmoA8zSbEKdhfuGbSvcPx1lKcSk=;
	b=Tp8adNK/Z2sN961I++EN/ZSdp4s/GG0SrNsxIGusX+KnP8h9pLMI6tZAuEPRJrQ6xhK+
	 9/mW2BTgDgCv+mSEI3+XNvGPK0ise/PaHQm9WgQHVNgRaejc8CXEeFBHrgHj/K8Tf8TXU
	 oEP3OJQzgWLjoZb28VWyXXjrp20xsuGXw5F/8ymAjdxJeDA7SB9zbTI+izCK2O0tIgwJL
	 1rJNArnoZ8+HK9WFRlEpN0+/G6Yn7C0kh/3ztlNhKdXq+pwwALLdXxKQonHYB6yjGTd0D
	 LtdnQwX6vQLV9iMP6QKHp58NShAtSlarImeV+hfbbTpEODguFi93PobNxQFIzkHXQ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XA1YukJ;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F31606A339
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 16:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F31606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XA1YukJ
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-865799869e1so1323795a34.3
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 08:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043475; x=1798648275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jtXXluT8szB3YsgjWmoA8zSbEKdhfuGbSvcPx1lKcSk=;
        b=0XA1YukJ6TgnM0WV0cMAZqR+AnG/qBync/6LJV1+Nd+TvZO11UWOre7yFnamM9E+QF
         kqb1n9/iZqB5bmC8mZtAE7ORKbIUcpO1JCgl6xtAQMGi4qJvk6yg0a4vDinBDQ8ajbc3
         +tboBB6DO5OBK4eoMCihJgZMCN5qDFKCp9FJ+Zs83T4vGkRL1kPJdmCDnDG/sm2QTPqs
         ahGnyHhLAjcjCroesnmYVo+umYn3OXS85DYM2Quip9dahPCyFDpiD4g6fSlkoX0D7H5s
         3f5SR8HrxZfClBQmpD+Z5tP044XujgVHAoRv0UHUigKROOHupFMbfoZmS4AcciPotnrY
         lknA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043475; x=1798648275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtXXluT8szB3YsgjWmoA8zSbEKdhfuGbSvcPx1lKcSk=;
        b=QelX3IvpwZGscd2EbCeO5OUZK+OmQb+ADR1ynaEQXZTx02dk0fuWlnAvNOPI8f6PIK
         sQPwMCyGil6g9tDoxgw27li3lxvOHHy6w4P+zzzr8hDlgL9lSslwroUMTwwMPqL1n9oK
         wt4iuxF4kkk1PqxIUTr6YolCBIrqJlbMtLdzKVizgR1g6d8Nh7FSBcH3dWtdoerwD+7L
         Bfo2lR7QRr2GQHsDO4LABoECKqW84Hwt4YGXc4egI3hU5MWDDTf+LJ06hh5aWmIobmcA
         BvKL1Y909PN7mNMQ/FegZbdy7br0mVe1d0E+B8X/FosfSV28lkE9yuk9KBuT7/i7psAu
         4gIg==
X-Gm-Message-State: AB4q+uFXYh2jKuJqA1/ojvLuj3ZNgsQmV//RFOcMG9+W2+3GNhS4a+f9
	Uosp2CDA0ZiMwu4tSkcUQO5tsR593RyiMqqqHJ2MsNMMe5sytVkYtXdN
X-Gm-Gg: AZFdTZecOzqvkSzUTlXt8nP3HgthhEDpoLttgDW1NEmN60tFfwCRwi3jqbsbfyRFIjS
	H7/coytMdrATtb1a95w7eW3DwEi/JNumoAublavFDaGczChNzKQlp1XwLfbAwW8JKWLvf1+kjNL
	isi9xMcgZECgPMu+AyQwlWcAQ5sNhKPeCeEm2oJvAWyThyuHXuszYSc91m6fIWgaj3F9IAXSwfs
	dJdXOjTdkg008rtMdBFQ2Wzwha0m5bdyHxdckrKyJYKnPnVtqpPxdul8IVDWMV+MgOcrMzpI/Ve
	kh3/yvv96IvzjxCinSr51P7jb3TpSzdh/9kC7JXTiqP0skjC8MzHZHwffTaV43I302eZ2SMYm+Z
	04iv4O27uI0b0nUyrR1M/9K17r3vaSlY2rV4FHEmiTa2XPyo4f4AVm9lLuviTisfdyeeceL9YFE
	4VxDNzp023COQKOTYVVFpHc1UZLn5V6h926R1/0CLvOJya6Vx9wbwaL8zX5k3VRm6p7LMgU2EB+
	iVdPqPiAhVdYPGOo2FN4pR1cL/YwFMg6s2OWILdk9UqQrDUqSS2b3/oII7tAYhfNuGjvWCYQgoJ
	CV4cm/vVmsMncQQ/n5UC0WZSWYB3NGfne+mCN7GZ2E7Bbzb2bSN0G9LkUY/dovNwrwvtiaGVGzG
	w//GKjcOi+3fX/6f9+R4XpKlSnhFLX58Bi9TkGcyaVyd5UIAQf67fT9Y00N2Q
X-Received: by 2002:a05:6830:44a5:b0:863:ad49:1f74 with SMTP id 46e09a7af769-8668402612cmr5008874a34.9.1798043475045;
        Wed, 23 Dec 2026 08:31:15 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm15051042a34.17.2026.12.23.08.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:14 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Sven Peter <sven@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Abdel Alkuor <abdelalkuor@geotab.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: tipd: Clear interrupts first for TPS25750
Date: Wed, 23 Dec 2026 16:31:11 +0000
Message-ID: <20261223163111.3461329-1-bailuyao1997@gmail.com>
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

tps25750_interrupt() reads INT_EVENT1, reads the status registers,
handles the plug event and only then writes the events back to
INT_CLEAR1. An event that occurs again between the read and the clear is
cleared without being handled: if the plug is removed right after the
handler has registered it, no plug event is left pending and the partner
stays registered with nothing plugged in.

Commit be5ae730ffa6 ("usb: typec: tipd: Clear interrupts first") fixed
this in cd321x_interrupt() and tps6598x_interrupt() but missed
tps25750_interrupt(). Clear the interrupts right after reading them
here too.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Reproduced in QEMU with a test module that emulates the TPS25750
registers on a software I2C adapter and removes the plug right after the
handler has read the STATUS register: the partner stayed registered in 5
of 5 rounds without this patch and was unregistered in 5 of 5 with it.

Fixes: 7e7a3c815d22 ("USB: typec: tps6598x: Add TPS25750 support")
Cc: stable@vger.kernel.org
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/usb/typec/tipd/core.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
index 02539378ffed..b9975d885ece 100644
--- a/drivers/usb/typec/tipd/core.c
+++ b/drivers/usb/typec/tipd/core.c
@@ -987,16 +987,18 @@ static irqreturn_t tps25750_interrupt(int irq, void *data)
 	if (!(event[0] | event[1]))
 		goto err_unlock;
 
+	tps6598x_block_write(tps, TPS_REG_INT_CLEAR1, event, 11);
+
 	if (!tps6598x_read_status(tps, &status))
-		goto err_clear_ints;
+		goto err_unlock;
 
 	if (event[0] & TPS_REG_INT_POWER_STATUS_UPDATE)
 		if (!tps->data->read_power_status(tps))
-			goto err_clear_ints;
+			goto err_unlock;
 
 	if (event[0] & TPS_REG_INT_DATA_STATUS_UPDATE)
 		if (!tps->data->read_data_status(tps))
-			goto err_clear_ints;
+			goto err_unlock;
 
 	/*
 	 * data/port roles could be updated independently after
@@ -1009,9 +1011,6 @@ static irqreturn_t tps25750_interrupt(int irq, void *data)
 
 	tps->status = status;
 
-err_clear_ints:
-	tps6598x_block_write(tps, TPS_REG_INT_CLEAR1, event, 11);
-
 err_unlock:
 	mutex_unlock(&tps->lock);
 

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

