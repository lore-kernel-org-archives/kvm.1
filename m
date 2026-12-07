Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639379;
	b=KsPmhYAZCObMAJrqexUx73Gik4QK+4ZI6vMrIDkIw7Dc6yaB4F7bADCOjq7aZKaqE5Gw
	 wqHwRnXNEL8sQoNJCAqFi/uAvmMc46qyE+YwKfhpvfwSPcNXtMJ3eSuyQ+Das0Mvc5mPp
	 d32LuADWNGe6Yc7EhlIrKbKEu5u2KGFkOkyLIFXHdqFzmpUxEXHWRfsqKBr7auQezsWTf
	 rKFbj0C9PySW6KFA0/Ul9g0HSLa/cSHoF1TT1gTT/bUkYCyd/L/5gtRlz5rCsv8Ph7eEy
	 wYeCbdYZCAglQavl27ZJrK69nKfX4TrOVYMQ4WsJO4zy5WjA0vSjDRaQMLuQOEPLuyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y7mkgZjMsj2NwSy5y+vcLfbyN3SGfBvK60jgQS+mJlc=;
	b=XFRZEjJ9pTWed2Dypp9V1l8JAmm2k4P0cx/nY3rDJj41uOKh7zw8cFCAG6A12MPdkCx7
	 iZ3pYCUNwdsq3SJRjt6E7pGyr7iwi5qWKXR1Oy4yrovo0S4h2q5mZHDz8NtDGW5rHyqWU
	 eMnmepuz+U089q+JlXcrG2rWJyGJMghx/tCz4RPc048lyDQ9cRBfq5aQCHyLG2kEyRMJb
	 t64kh3yxp9OYbW1fQ984KA3HaKEEePGjRUKKbqwFelDwssv/keFhmAqT7VDMJfm6D2NLB
	 sXSC6Eej0fGXJdXgzJqqTqH2tz2nmCV0it28d8u/AM4NAlFI9CQmolgQyjJcsZCa4rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PLcu3smC;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667A1606A31F;
	Mon,  7 Dec 2026 10:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PLcu3smC
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770GmE209498;
	Mon, 7 Dec 2026 10:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=y7mkgZ
	jMsj2NwSy5y+vcLfbyN3SGfBvK60jgQS+mJlc=; b=PLcu3smClPGrrYiIdsXSa5
	8nXnwC0N/9KjbfUd3pQCjwVjM039g91VaUY/Yq65ZslCUljg5TyES6aVMd2Z0fOU
	YPu/MsomMLUFEZxtCGwhUQBiDZSesxOLP1rmTVjlHzOvenIj4f8HvjrT6T9b4dU/
	G6CKhSsvdO6fn4RJbafv61xcjpckca7OxjndoaODxVdC9ofKF4b7EzbteaNFaxs9
	ZgqiotrOdH8dNocGVBZb2oYTAabc7otLzCbOR4H2YOq5rUPoG+0HldftQVxdosmP
	WRf7BcfLCuKOC2m7DkLwHtGRTu/I9KONZoLvbhpKOIPfponzh7ObSEEjT0OFrOSA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7ddax-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:26 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nE831397131;
	Mon, 7 Dec 2026 10:29:26 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavmrqv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:26 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7ATPpS24445538
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:29:25 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9DB8A5803F;
	Mon,  7 Dec 2026 10:29:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 89E2358056;
	Mon,  7 Dec 2026 10:29:22 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.32.167])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:29:22 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
        Jordan Niethe <jniethe5@gmail.com>, linuxppc-dev@lists.ozlabs.org,
        kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] KVM: PPC: Fix guest state buffer kernel-doc names and parameters
Date: Mon,  7 Dec 2026 15:59:20 +0530
Message-ID: <179663924641.701723.74026266997504203.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260910033655.16127-1-kmehltretter@gmail.com>
References: <20260910033655.16127-1-kmehltretter@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXwoFvO7ieqisy
 jYtN9kT/bmJpM5wSd6MmutWbahJKj1UxikjHqm1aEQrjLxxefGtgAlpMJP/qLU6+kkBVGFan0Bv
 SZ2UF2LitX6LpDW295rLhHik6xkgII4D0uCXa0hlMEgr6RJxcvcafAS9H50S+23absu46e+KyOi
 UsMJVbOni0BuS+4DkTCbyua4rJ1QskX4Vfme3jJ4Gx0lKkqXbpV2xvjw05gZ0qdnbadVNwL0t6N
 5m/8p5tS4dpavRckGtSfeQALn5wmcPIZ3WyblSx3fBWF7pII16OL4z4lifRcWIxnz3Q/SUkFYB6
 rppX3KQLJ+S7maPNMlFnxW/c/d2GtyOGRPndpYnRt2TqPWe3aleB07rraJyafhLYXScBqMBDmgG
 VB76326ZvqZyWjAhZsKQzNiql7vv8HBY2HJI00uVx+yMZcutkyrQ0BHfsdrWsVG0iblMMHUVI7z
 eMuHqj3ecMuJHiuK+Sw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXx3C543aQmWP1
 eb18t+pWQmU5wWrjDc5mT7I772YWHbpwLyjFk9wk7jo96yZx9ZNxoOtzOaLGVViXUanvmvZs0D3
 7KPqA1F731ShPw4DldZe+VUXW9/c9b4=
X-Proofpoint-GUID: 5kfqFQkmx1nYJTKENPmapliwOvW542Ve
X-Proofpoint-ORIG-GUID: fwstyubI-GNcjP64LdjZWA79d9odoupq
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b168a87 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=X4PC4h9-golz9BuYpuMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

On Thu, 10 Sep 2026 05:36:55 +0200, Karl Mehltretter wrote:
> Several guest state buffer comments use copied function or parameter
> names. In particular, kvmppc_gsm_for_each() describes a parser and an
> element argument, although it takes a message and yields IDs.
> kvmppc_gsm_include_all() also describes an ID argument it does not take.
> 
> Match the headings and parameter descriptions to their declarations,
> and describe the parser argument and vector output with their actual
> roles.
> 
> [...]

Applied to powerpc/next.

[1/1] KVM: PPC: Fix guest state buffer kernel-doc names and parameters
      https://git.kernel.org/powerpc/c/10f98d20cd299de9d76b33306fd5184f96257efc

cheers
